.class public Lorg/mozilla/javascript/Parser;
.super Ljava/lang/Object;
.source "Parser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Parser$CurrentPositionReporter;,
        Lorg/mozilla/javascript/Parser$ParserException;,
        Lorg/mozilla/javascript/Parser$PerFunctionVariables;,
        Lorg/mozilla/javascript/Parser$ConditionData;,
        Lorg/mozilla/javascript/Parser$Transformer;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final ARGC_LIMIT:I = 0x10000

.field static final CLEAR_TI_MASK:I = 0xffff

.field private static final GET_ENTRY:I = 0x2

.field private static final METHOD_ENTRY:I = 0x8

.field private static final PROP_ENTRY:I = 0x1

.field private static final SET_ENTRY:I = 0x4

.field static final TI_AFTER_EOL:I = 0x10000

.field static final TI_CHECK_LABEL:I = 0x20000


# instance fields
.field calledByCompileFunction:Z

.field compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private currentFlaggedToken:I

.field private currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

.field private currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

.field currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

.field currentScope:Lorg/mozilla/javascript/ast/Scope;

.field currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

.field private currentToken:I

.field private defaultUseStrictDirective:Z

.field private endFlags:I

.field private errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

.field private errorReporter:Lorg/mozilla/javascript/ErrorReporter;

.field private inDestructuringAssignment:Z

.field private inForInit:Z

.field protected inUseStrictDirective:Z

.field private insideMethod:Z

.field private labelSet:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/ast/LabeledStatement;",
            ">;"
        }
    .end annotation
.end field

.field private lastTokenColumn:I

.field private lastTokenLineno:I

.field private loopAndSwitchSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Jump;",
            ">;"
        }
    .end annotation
.end field

.field private loopSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Loop;",
            ">;"
        }
    .end annotation
.end field

.field protected nestingOfFunction:I

.field protected nestingOfFunctionParams:I

.field private parseFinished:Z

.field private prevNameTokenColumn:I

.field private prevNameTokenLineno:I

.field private prevNameTokenStart:I

.field private prevNameTokenString:Ljava/lang/String;

.field private scannedComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Comment;",
            ">;"
        }
    .end annotation
.end field

.field private sourceChars:[C

.field private sourceURI:Ljava/lang/String;

.field private syntaxErrorCount:I

.field private ts:Lorg/mozilla/javascript/TokenStream;


# direct methods
.method static bridge synthetic -$$Nest$fgetendFlags(Lorg/mozilla/javascript/Parser;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetinForInit(Lorg/mozilla/javascript/Parser;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlabelSet(Lorg/mozilla/javascript/Parser;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloopAndSwitchSet(Lorg/mozilla/javascript/Parser;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloopSet(Lorg/mozilla/javascript/Parser;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputendFlags(Lorg/mozilla/javascript/Parser;I)V
    .locals 0

    iput p1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputinForInit(Lorg/mozilla/javascript/Parser;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlabelSet(Lorg/mozilla/javascript/Parser;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloopAndSwitchSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloopSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 108
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 176
    new-instance v0, Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v0}, Lorg/mozilla/javascript/CompilerEnvirons;-><init>()V

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 177
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 180
    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V

    .line 181
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "errorReporter"    # Lorg/mozilla/javascript/ErrorReporter;

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 158
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 161
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenLineno:I

    .line 162
    iput v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenColumn:I

    .line 184
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 185
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    .line 186
    instance-of v0, p2, Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_0

    .line 187
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    .line 189
    :cond_0
    return-void
.end method

.method private addError(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 7
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 295
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    .line 296
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 297
    .local v2, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_0

    .line 298
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v0, v2, v1, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;II)V

    move v4, p5

    move-object v5, p6

    move v6, p7

    goto :goto_0

    .line 300
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    move v4, p5

    move-object v5, p6

    move v6, p7

    .end local p5    # "line":I
    .end local p6    # "lineSource":Ljava/lang/String;
    .end local p7    # "lineOffset":I
    .local v4, "line":I
    .local v5, "lineSource":Ljava/lang/String;
    .local v6, "lineOffset":I
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 302
    :goto_0
    return-void
.end method

.method private addExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2705
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mulExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2707
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2708
    .local v2, "opPos":I
    const/16 v3, 0x15

    if-eq v1, v3, :cond_1

    const/16 v3, 0x16

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 2715
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :cond_0
    return-object v0

    .line 2709
    .restart local v1    # "tt":I
    .restart local v2    # "opPos":I
    :cond_1
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2710
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mulExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2711
    goto :goto_0
.end method

.method private addStrictWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 264
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 265
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    .line 267
    :cond_0
    return-void
.end method

.method private addWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 8
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 277
    move-object v2, p2

    .end local p2    # "messageArg":Ljava/lang/String;
    .local v2, "messageArg":Ljava/lang/String;
    invoke-virtual {p0, p1, v2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 278
    .local p2, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->reportWarningAsError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 279
    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move v7, p7

    .end local p1    # "messageId":Ljava/lang/String;
    .end local p3    # "position":I
    .end local p4    # "length":I
    .end local p5    # "line":I
    .end local p6    # "lineSource":Ljava/lang/String;
    .end local p7    # "lineOffset":I
    .local v1, "messageId":Ljava/lang/String;
    .local v3, "position":I
    .local v4, "length":I
    .local v5, "line":I
    .local v6, "lineSource":Ljava/lang/String;
    .local v7, "lineOffset":I
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    move p4, v5

    move-object p5, v6

    move p6, v7

    .end local v5    # "line":I
    .end local v6    # "lineSource":Ljava/lang/String;
    .end local v7    # "lineOffset":I
    .local p4, "line":I
    .local p5, "lineSource":Ljava/lang/String;
    .local p6, "lineOffset":I
    goto :goto_0

    .line 280
    .end local v1    # "messageId":Ljava/lang/String;
    .end local v3    # "position":I
    .end local v4    # "length":I
    .restart local p1    # "messageId":Ljava/lang/String;
    .restart local p3    # "position":I
    .local p4, "length":I
    .local p5, "line":I
    .local p6, "lineSource":Ljava/lang/String;
    .restart local p7    # "lineOffset":I
    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, p4

    move p4, p5

    move-object p5, p6

    move p6, p7

    .end local p1    # "messageId":Ljava/lang/String;
    .end local p3    # "position":I
    .end local p7    # "lineOffset":I
    .restart local v1    # "messageId":Ljava/lang/String;
    .restart local v3    # "position":I
    .restart local v4    # "length":I
    .local p4, "line":I
    .local p5, "lineSource":Ljava/lang/String;
    .local p6, "lineOffset":I
    iget-object p1, v0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz p1, :cond_1

    .line 281
    iget-object p1, v0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object p3, v0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {p1, p2, p3, v3, v4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 283
    :cond_1
    iget-object p1, v0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object p3, v0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface/range {p1 .. p6}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 285
    :goto_0
    return-void
.end method

.method private andExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2606
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitOrExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2607
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v1, 0x1

    const/16 v2, 0x76

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2608
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2609
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->andExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2611
    .end local v1    # "opPos":I
    :cond_0
    return-object v0
.end method

.method private argumentList()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/AstNode;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2880
    const/16 v0, 0x61

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 2882
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2883
    .local v2, "result":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2884
    .local v3, "wasInForInit":Z
    const/4 v4, 0x0

    iput-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2887
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    if-ne v5, v0, :cond_2

    .line 2889
    goto :goto_2

    .line 2891
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x4e

    if-ne v5, v6, :cond_3

    .line 2892
    const-string v5, "msg.yield.parenthesized"

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2894
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2895
    .local v5, "en":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v7, 0x84

    if-ne v6, v7, :cond_4

    .line 2897
    :try_start_1
    invoke-direct {p0, v5, v4, v1}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2898
    :catch_0
    move-exception v6

    .line 2900
    :goto_0
    goto :goto_1

    .line 2902
    :cond_4
    :try_start_2
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2904
    .end local v5    # "en":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    const/16 v5, 0x62

    invoke-direct {p0, v5, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v5, :cond_1

    .line 2906
    :goto_2
    iput-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2907
    nop

    .line 2909
    const-string v4, "msg.no.paren.arg"

    invoke-direct {p0, v0, v4, v1}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2910
    return-object v2

    .line 2906
    :catchall_0
    move-exception v0

    iput-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2907
    throw v0
.end method

.method private arrayComprehension(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3575
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3576
    .local v0, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;>;"
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    const/16 v2, 0x84

    if-ne v1, v2, :cond_0

    .line 3577
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->arrayComprehensionLoop()Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3579
    :cond_0
    const/4 v1, -0x1

    .line 3580
    .local v1, "ifPos":I
    const/4 v2, 0x0

    .line 3581
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x7d

    if-ne v3, v4, :cond_1

    .line 3582
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3583
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v3, p2

    .line 3584
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 3586
    :cond_1
    const-string v3, "msg.no.bracket.arg"

    const/4 v4, 0x1

    const/16 v5, 0x5d

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3587
    new-instance v3, Lorg/mozilla/javascript/ast/ArrayComprehension;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, p2

    invoke-direct {v3, p2, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;-><init>(II)V

    .line 3588
    .local v3, "pn":Lorg/mozilla/javascript/ast/ArrayComprehension;
    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setResult(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3589
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setLoops(Ljava/util/List;)V

    .line 3590
    if-eqz v2, :cond_2

    .line 3591
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setIfPosition(I)V

    .line 3592
    iget-object v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilter(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3593
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilterLp(I)V

    .line 3594
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilterRp(I)V

    .line 3596
    :cond_2
    return-object v3
.end method

.method private arrayComprehensionLoop()Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3600
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    const/16 v1, 0x84

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3601
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3602
    .local v0, "pos":I
    const/4 v1, -0x1

    .local v1, "eachPos":I
    const/4 v2, -0x1

    .local v2, "lp":I
    const/4 v3, -0x1

    .local v3, "rp":I
    const/4 v4, -0x1

    .line 3603
    .local v4, "inPos":I
    const/4 v5, 0x0

    .line 3604
    .local v5, "isForOf":Z
    new-instance v6, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    invoke-direct {v6, v0}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;-><init>(I)V

    .line 3606
    .local v6, "pn":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 3608
    const/16 v7, 0x2c

    const/4 v8, 0x1

    :try_start_0
    invoke-direct {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "msg.no.paren.for"

    if-eqz v9, :cond_2

    .line 3609
    :try_start_1
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v9}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v9

    const-string v11, "each"

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 3610
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v9, v0

    goto :goto_0

    .line 3612
    :cond_1
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3615
    :cond_2
    :goto_0
    const/16 v9, 0x60

    invoke-direct {p0, v9, v10, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 3616
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v9, v0

    .line 3619
    :cond_3
    const/4 v9, 0x0

    .line 3620
    .local v9, "iter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v10

    sparse-switch v10, :sswitch_data_0

    .line 3632
    const-string v10, "msg.bad.var"

    goto :goto_1

    .line 3624
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    move-object v9, v10

    .line 3625
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3626
    goto :goto_2

    .line 3628
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3629
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v10

    move-object v9, v10

    .line 3630
    goto :goto_2

    .line 3632
    :goto_1
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3637
    :goto_2
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v10

    if-ne v10, v7, :cond_4

    .line 3638
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v7

    const/16 v10, 0xa7

    invoke-virtual {p0, v10, v7, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 3641
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v7

    const/4 v10, -0x1

    sparse-switch v7, :sswitch_data_1

    goto :goto_3

    .line 3643
    :sswitch_2
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v4, v7, v0

    .line 3644
    goto :goto_4

    .line 3646
    :sswitch_3
    const-string v7, "of"

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v11}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 3647
    if-eq v1, v10, :cond_5

    .line 3648
    const-string v7, "msg.invalid.for.each"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3650
    :cond_5
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v4, v7, v0

    .line 3651
    const/4 v5, 0x1

    .line 3652
    goto :goto_4

    .line 3656
    :cond_6
    :goto_3
    const-string v7, "msg.in.after.for.name"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3658
    :goto_4
    const/4 v7, 0x0

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    .line 3659
    .local v11, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const-string v12, "msg.no.paren.for.ctrl"

    const/16 v13, 0x61

    invoke-direct {p0, v13, v12, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_7

    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v3, v12, v0

    .line 3661
    :cond_7
    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v12, v0

    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setLength(I)V

    .line 3662
    invoke-virtual {v6, v9}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3663
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3664
    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setInPosition(I)V

    .line 3665
    invoke-virtual {v6, v1}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setEachPosition(I)V

    .line 3666
    if-eq v1, v10, :cond_8

    goto :goto_5

    :cond_8
    move v8, v7

    :goto_5
    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIsForEach(Z)V

    .line 3667
    invoke-virtual {v6, v2, v3}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setParens(II)V

    .line 3668
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIsForOf(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3669
    nop

    .line 3671
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3669
    return-object v6

    .line 3671
    .end local v9    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v11    # "obj":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v7

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3672
    throw v7

    :sswitch_data_0
    .sparse-switch
        0x2c -> :sswitch_1
        0x5c -> :sswitch_0
        0x5e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x2c -> :sswitch_3
        0x39 -> :sswitch_2
    .end sparse-switch
.end method

.method private arrayLiteral()Lorg/mozilla/javascript/ast/AstNode;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3513
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x5c

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3514
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .local v1, "end":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3515
    .local v3, "column":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3516
    .local v4, "elements":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v5, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-direct {v5, v0}, Lorg/mozilla/javascript/ast/ArrayLiteral;-><init>(I)V

    .line 3517
    .local v5, "pn":Lorg/mozilla/javascript/ast/ArrayLiteral;
    const/4 v6, 0x1

    .line 3518
    .local v6, "after_lb_or_comma":Z
    const/4 v7, -0x1

    .line 3519
    .local v7, "afterComma":I
    const/4 v8, 0x0

    .line 3521
    .local v8, "skipCount":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v9

    .line 3522
    .local v9, "tt":I
    const/16 v10, 0x62

    const/4 v11, 0x1

    if-ne v9, v10, :cond_2

    .line 3523
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3524
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3525
    if-nez v6, :cond_1

    .line 3526
    const/4 v6, 0x1

    goto/16 :goto_3

    .line 3528
    :cond_1
    new-instance v10, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v10, v12, v11}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3529
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_3

    .line 3531
    :cond_2
    const/16 v10, 0xaf

    if-ne v9, v10, :cond_3

    .line 3532
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    goto :goto_3

    .line 3533
    :cond_3
    const/16 v10, 0x5d

    if-ne v9, v10, :cond_4

    .line 3534
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3540
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3541
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    add-int/2addr v10, v6

    invoke-virtual {v5, v10}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setDestructuringLength(I)V

    .line 3542
    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setSkipCount(I)V

    .line 3543
    const/4 v10, -0x1

    if-eq v7, v10, :cond_6

    invoke-direct {p0, v0, v4, v7}, Lorg/mozilla/javascript/Parser;->warnTrailingComma(ILjava/util/List;I)V

    goto :goto_1

    .line 3545
    :cond_4
    const/16 v10, 0x84

    if-ne v9, v10, :cond_5

    if-nez v6, :cond_5

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-ne v10, v11, :cond_5

    .line 3546
    const/4 v10, 0x0

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/ast/AstNode;

    invoke-direct {p0, v10, v0}, Lorg/mozilla/javascript/Parser;->arrayComprehension(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    return-object v10

    .line 3547
    :cond_5
    const-string v10, "msg.no.bracket.arg"

    if-nez v9, :cond_8

    .line 3548
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3549
    nop

    .line 3559
    .end local v9    # "tt":I
    :cond_6
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/ast/AstNode;

    .line 3560
    .local v10, "e":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v5, v10}, Lorg/mozilla/javascript/ast/ArrayLiteral;->addElement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3561
    .end local v10    # "e":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 3562
    :cond_7
    sub-int v9, v1, v0

    invoke-virtual {v5, v9}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setLength(I)V

    .line 3563
    invoke-virtual {v5, v2, v3}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setLineColumnNumber(II)V

    .line 3564
    return-object v5

    .line 3551
    .restart local v9    # "tt":I
    :cond_8
    if-nez v6, :cond_9

    .line 3552
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3554
    :cond_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3555
    const/4 v6, 0x0

    .line 3556
    const/4 v7, -0x1

    .line 3558
    .end local v9    # "tt":I
    :goto_3
    goto/16 :goto_0
.end method

.method private arrowFunction(Lorg/mozilla/javascript/ast/AstNode;II)Lorg/mozilla/javascript/ast/AstNode;
    .locals 16
    .param p1, "params"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "startLine"    # I
    .param p3, "startColumn"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1060
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v8

    .line 1062
    .local v8, "baseLineno":I
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    move v9, v0

    .line 1064
    .local v9, "functionSourceStart":I
    new-instance v2, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v2, v9}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>(I)V

    .line 1065
    .local v2, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 1066
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1070
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1071
    .local v4, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 1072
    .local v5, "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 1074
    .local v6, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v3, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v3, v1, v2}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    move-object v10, v3

    .line 1078
    .local v10, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :try_start_0
    instance-of v3, v7, Lorg/mozilla/javascript/ast/ParenthesizedExpression;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_3

    .line 1079
    :try_start_1
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v3

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setParens(II)V

    .line 1080
    const/16 v3, 0x1c

    invoke-virtual {v7, v3, v11}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v12, 0x1

    if-ne v11, v12, :cond_1

    .line 1081
    :try_start_2
    invoke-virtual {v2, v3, v12}, Lorg/mozilla/javascript/ast/FunctionNode;->putIntProp(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1083
    :cond_1
    :try_start_3
    move-object v3, v7

    check-cast v3, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1084
    .local v3, "p":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v11, v3, Lorg/mozilla/javascript/ast/EmptyExpression;

    if-nez v11, :cond_2

    .line 1085
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1087
    .end local v3    # "p":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    move-object/from16 v1, p0

    goto :goto_1

    .line 1117
    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_3

    .line 1088
    :cond_3
    move-object/from16 v1, p0

    move-object v3, v7

    :try_start_4
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V

    .line 1092
    :goto_1
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 1093
    new-instance v3, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x62

    invoke-direct {v3, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1095
    .local v3, "destructuringNode":Lorg/mozilla/javascript/Node;
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 1096
    .local v11, "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    const/4 v12, 0x0

    .line 1097
    .local v12, "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    nop

    .line 1098
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/mozilla/javascript/ast/AstNode;

    .line 1100
    .end local v12    # "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    .local v13, "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    nop

    .line 1103
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/mozilla/javascript/Node;

    .line 1104
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v1, v14}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v14

    .line 1101
    const/16 v15, 0x87

    invoke-virtual {v1, v15, v12, v14, v13}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1106
    .local v12, "assign":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3, v12}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1107
    .end local v11    # "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v12    # "assign":Lorg/mozilla/javascript/Node;
    .end local v13    # "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 1108
    :cond_4
    const/16 v7, 0x17

    invoke-virtual {v2, v7, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->putProp(ILjava/lang/Object;)V

    .line 1111
    .end local v3    # "destructuringNode":Lorg/mozilla/javascript/Node;
    :cond_5
    invoke-direct {v1, v0, v2}, Lorg/mozilla/javascript/Parser;->parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1112
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1113
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v3

    add-int/2addr v3, v9

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v7

    add-int/2addr v3, v7

    .line 1114
    .local v3, "end":I
    invoke-virtual {v2, v9, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setRawSourceBounds(II)V

    .line 1115
    sub-int v7, v3, v9

    invoke-virtual {v2, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->setLength(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1117
    .end local v0    # "body":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "end":I
    invoke-virtual {v10}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1118
    nop

    .line 1120
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1121
    const-string v0, "msg.arrowfunction.generator"

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1122
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    return-object v0

    .line 1125
    :cond_6
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 1126
    invoke-virtual {v2, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setBaseLineno(I)V

    .line 1127
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setEndLineno(I)V

    .line 1128
    move/from16 v3, p2

    move/from16 v7, p3

    invoke-virtual {v2, v3, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->setLineColumnNumber(II)V

    .line 1130
    return-object v2

    .line 1117
    :catchall_1
    move-exception v0

    :goto_3
    move/from16 v3, p2

    move/from16 v7, p3

    invoke-virtual {v10}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1118
    throw v0
.end method

.method private arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V
    .locals 10
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .param p2, "params"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/FunctionNode;",
            "Lorg/mozilla/javascript/ast/AstNode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/ast/AstNode;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1140
    .local p3, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .local p4, "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .local p5, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    instance-of v0, p2, Lorg/mozilla/javascript/ast/ArrayLiteral;

    const/4 v1, 0x0

    const/16 v2, 0x60

    if-nez v0, :cond_c

    instance-of v0, p2, Lorg/mozilla/javascript/ast/ObjectLiteral;

    if-eqz v0, :cond_0

    move-object v4, p0

    move-object v5, p1

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    goto/16 :goto_2

    .line 1146
    :cond_0
    instance-of v0, p2, Lorg/mozilla/javascript/ast/InfixExpression;

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v3, 0x62

    if-ne v0, v3, :cond_1

    .line 1147
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/InfixExpression;

    .line 1149
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/InfixExpression;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1147
    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .end local p1    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local p3    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local p4    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local p5    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v2, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .local v4, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .local v5, "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .local v6, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V

    .line 1153
    move-object v7, v4

    move-object v8, v5

    move-object v9, v6

    move-object v5, v2

    .end local v2    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v4    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v6    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v5, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .local v7, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .local v8, "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .local v9, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object p1, p2

    check-cast p1, Lorg/mozilla/javascript/ast/InfixExpression;

    .line 1155
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 1153
    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V

    goto/16 :goto_3

    .line 1146
    .end local v5    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v7    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v8    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v9    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .restart local p3    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .restart local p4    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .restart local p5    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1
    move-object v4, p0

    move-object v5, p1

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    .line 1159
    .end local p1    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local p3    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local p4    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local p5    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v5    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .restart local v7    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .restart local v8    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .restart local v9    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    instance-of p1, p2, Lorg/mozilla/javascript/ast/Name;

    if-eqz p1, :cond_6

    .line 1160
    invoke-virtual {v5, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1161
    move-object p1, p2

    check-cast p1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object p1

    .line 1162
    .local p1, "paramName":Ljava/lang/String;
    invoke-virtual {p0, v2, p1}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 1164
    iget-boolean p3, v4, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz p3, :cond_5

    .line 1165
    const-string p3, "eval"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_2

    const-string p3, "arguments"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1166
    :cond_2
    const-string p3, "msg.bad.id.strict"

    invoke-virtual {p0, p3, p1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1168
    :cond_3
    invoke-interface {v9, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    const-string p3, "msg.dup.param.strict"

    invoke-virtual {p0, p3, p1}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1169
    :cond_4
    invoke-interface {v9, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1171
    .end local p1    # "paramName":Ljava/lang/String;
    :cond_5
    goto/16 :goto_3

    :cond_6
    instance-of p1, p2, Lorg/mozilla/javascript/ast/Assignment;

    const-string p3, "msg.no.parm"

    if-eqz p1, :cond_b

    .line 1172
    iget-object p1, v4, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result p1

    const/16 p4, 0xc8

    if-lt p1, p4, :cond_a

    .line 1173
    move-object p1, p2

    check-cast p1, Lorg/mozilla/javascript/ast/Assignment;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p1

    .line 1174
    .local p1, "rhs":Lorg/mozilla/javascript/ast/AstNode;
    move-object p4, p2

    check-cast p4, Lorg/mozilla/javascript/ast/Assignment;

    invoke-virtual {p4}, Lorg/mozilla/javascript/ast/Assignment;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 1178
    .local v6, "lhs":Lorg/mozilla/javascript/ast/AstNode;
    instance-of p4, v6, Lorg/mozilla/javascript/ast/Name;

    if-eqz p4, :cond_7

    .line 1179
    move-object p3, v6

    check-cast p3, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object p3

    .line 1180
    .local p3, "paramName":Ljava/lang/String;
    invoke-virtual {v5, p3, p1}, Lorg/mozilla/javascript/ast/FunctionNode;->putDefaultParams(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1181
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V

    goto :goto_1

    .line 1183
    .end local p3    # "paramName":Ljava/lang/String;
    :cond_7
    instance-of p4, v6, Lorg/mozilla/javascript/ast/ArrayLiteral;

    if-nez p4, :cond_9

    instance-of p4, v6, Lorg/mozilla/javascript/ast/ObjectLiteral;

    if-eqz p4, :cond_8

    goto :goto_0

    .line 1191
    :cond_8
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result p4

    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result p5

    invoke-virtual {p0, p3, p4, p5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1192
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object p3

    invoke-virtual {v5, p3}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_1

    .line 1184
    :cond_9
    :goto_0
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1185
    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1186
    iget-object p3, v4, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object p3

    .line 1187
    .local p3, "pname":Ljava/lang/String;
    invoke-virtual {p0, v2, p3, v1}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 1188
    invoke-interface {v7, p3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1189
    invoke-interface {v8, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1190
    .end local p3    # "pname":Ljava/lang/String;
    nop

    .line 1194
    .end local v6    # "lhs":Lorg/mozilla/javascript/ast/AstNode;
    .end local p1    # "rhs":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    goto :goto_3

    .line 1195
    :cond_a
    const-string p1, "msg.default.args"

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_3

    .line 1198
    :cond_b
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result p1

    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result p4

    invoke-virtual {p0, p3, p1, p4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1199
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object p1

    invoke-virtual {v5, p1}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_3

    .line 1140
    .end local v5    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v7    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v8    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v9    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p1, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .local p3, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .restart local p4    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .restart local p5    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_c
    move-object v4, p0

    move-object v5, p1

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    .line 1141
    .end local p1    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local p3    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local p4    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local p5    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v5    # "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    .restart local v7    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .restart local v8    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .restart local v9    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_2
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1142
    invoke-virtual {v5, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1143
    iget-object p1, v4, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object p1

    .line 1144
    .local p1, "pname":Ljava/lang/String;
    invoke-virtual {p0, v2, p1, v1}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 1145
    invoke-interface {v7, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1146
    .end local p1    # "pname":Ljava/lang/String;
    nop

    .line 1201
    :goto_3
    return-void
.end method

.method private assignExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2491
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2492
    .local v0, "tt":I
    const/16 v1, 0x4e

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 2493
    invoke-direct {p0, v0, v2}, Lorg/mozilla/javascript/Parser;->returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    return-object v1

    .line 2498
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v1, "startLine":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v3

    .line 2500
    .local v3, "startColumn":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2501
    .local v4, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v5, 0x0

    .line 2502
    .local v5, "hasEOL":Z
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v0

    .line 2503
    if-ne v0, v2, :cond_1

    .line 2504
    const/4 v5, 0x1

    .line 2505
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2507
    :cond_1
    const/16 v6, 0x63

    if-gt v6, v0, :cond_4

    const/16 v6, 0x72

    if-gt v0, v6, :cond_4

    .line 2508
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2511
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 2513
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2514
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2515
    .local v6, "opPos":I
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->isNotValidSimpleAssignmentTarget(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2516
    const-string v7, "msg.syntax.invalid.assignment.lhs"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2518
    :cond_2
    new-instance v7, Lorg/mozilla/javascript/ast/Assignment;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-direct {v7, v0, v4, v8, v6}, Lorg/mozilla/javascript/ast/Assignment;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v4, v7

    .line 2520
    if-eqz v2, :cond_3

    .line 2521
    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2523
    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v6    # "opPos":I
    :cond_3
    goto :goto_0

    :cond_4
    const/16 v6, 0x5b

    if-ne v0, v6, :cond_5

    .line 2526
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    if-eqz v2, :cond_7

    .line 2527
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    goto :goto_0

    .line 2529
    :cond_5
    if-nez v5, :cond_6

    const/16 v6, 0xb2

    if-ne v0, v6, :cond_6

    .line 2530
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2531
    invoke-direct {p0, v4, v1, v3}, Lorg/mozilla/javascript/Parser;->arrowFunction(Lorg/mozilla/javascript/ast/AstNode;II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    goto :goto_0

    .line 2532
    :cond_6
    const/16 v6, 0x1d

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v6

    if-ne v6, v2, :cond_7

    iget-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    if-nez v2, :cond_7

    .line 2534
    const-string v2, "msg.syntax"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2536
    :cond_7
    :goto_0
    return-object v4
.end method

.method private attributeAccess()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3220
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    .local v0, "tt":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3222
    .local v1, "atPos":I
    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    .line 3237
    const-string v2, "msg.no.name.after.xmlAttr"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3238
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    .line 3234
    :sswitch_0
    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;

    move-result-object v2

    return-object v2

    .line 3225
    :sswitch_1
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3229
    :sswitch_2
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v4

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v5

    const-string v6, "*"

    invoke-direct {p0, v3, v6, v4, v5}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3230
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_2
        0x2c -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 4
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1421
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekFlaggedToken()I

    move-result v0

    .line 1422
    .local v0, "ttFlagged":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    .line 1423
    .local v1, "pos":I
    const v2, 0xffff

    and-int/2addr v2, v0

    sparse-switch v2, :sswitch_data_0

    .line 1439
    const/high16 v2, 0x10000

    and-int/2addr v2, v0

    if-nez v2, :cond_0

    .line 1441
    const-string v2, "msg.no.semi.stmt"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 1426
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1428
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 1429
    goto :goto_0

    .line 1436
    :sswitch_1
    add-int/lit8 v2, v1, 0x1

    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->warnMissingSemi(II)V

    .line 1437
    goto :goto_0

    .line 1443
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->warnMissingSemi(II)V

    .line 1447
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_1
        0x0 -> :sswitch_1
        0x5b -> :sswitch_0
        0x5f -> :sswitch_1
    .end sparse-switch
.end method

.method private bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2633
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->eqExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2634
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xb

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2635
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2636
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->eqExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2637
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2638
    :cond_0
    return-object v0
.end method

.method private bitOrExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2615
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2616
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0x9

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2617
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2618
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2619
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2620
    :cond_0
    return-object v0
.end method

.method private bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2624
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2625
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xa

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2626
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2627
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2628
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2629
    :cond_0
    return-object v0
.end method

.method private block()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2153
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x5e

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2154
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2155
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2156
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/Scope;-><init>(I)V

    .line 2157
    .local v1, "block":Lorg/mozilla/javascript/ast/Scope;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/Scope;->setLineColumnNumber(II)V

    .line 2158
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 2160
    :try_start_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    .line 2161
    const-string v2, "msg.no.brace.block"

    const/4 v3, 0x1

    const/16 v4, 0x5f

    invoke-direct {p0, v4, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2162
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/Scope;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2163
    nop

    .line 2165
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2163
    return-object v1

    .line 2165
    :catchall_0
    move-exception v2

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2166
    throw v2
.end method

.method private breakStatement()Lorg/mozilla/javascript/ast/BreakStatement;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1953
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x85

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1954
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1955
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .local v2, "end":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 1956
    .local v3, "column":I
    const/4 v4, 0x0

    .line 1957
    .local v4, "breakLabel":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v5

    const/16 v6, 0x2c

    if-ne v5, v6, :cond_1

    .line 1958
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 1959
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    .line 1963
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;

    move-result-object v5

    .line 1965
    .local v5, "labels":Lorg/mozilla/javascript/ast/LabeledStatement;
    if-nez v5, :cond_2

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v6

    .line 1967
    .local v6, "breakTarget":Lorg/mozilla/javascript/ast/Jump;
    :goto_0
    if-nez v6, :cond_5

    if-nez v4, :cond_5

    .line 1968
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-eqz v7, :cond_4

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 1971
    :cond_3
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v6, v7

    check-cast v6, Lorg/mozilla/javascript/ast/Jump;

    goto :goto_2

    .line 1969
    :cond_4
    :goto_1
    const-string v7, "msg.bad.break"

    sub-int v8, v2, v1

    invoke-virtual {p0, v7, v1, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1975
    :cond_5
    :goto_2
    if-eqz v4, :cond_6

    .line 1976
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v7

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v8

    invoke-virtual {v4, v7, v8}, Lorg/mozilla/javascript/ast/Name;->setLineColumnNumber(II)V

    .line 1979
    :cond_6
    new-instance v7, Lorg/mozilla/javascript/ast/BreakStatement;

    sub-int v8, v2, v1

    invoke-direct {v7, v1, v8}, Lorg/mozilla/javascript/ast/BreakStatement;-><init>(II)V

    .line 1980
    .local v7, "pn":Lorg/mozilla/javascript/ast/BreakStatement;
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/BreakStatement;->setBreakLabel(Lorg/mozilla/javascript/ast/Name;)V

    .line 1982
    if-eqz v6, :cond_7

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ast/BreakStatement;->setBreakTarget(Lorg/mozilla/javascript/ast/Jump;)V

    .line 1983
    :cond_7
    invoke-virtual {v7, v0, v3}, Lorg/mozilla/javascript/ast/BreakStatement;->setLineColumnNumber(II)V

    .line 1984
    return-object v7
.end method

.method private checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V
    .locals 4
    .param p1, "expr"    # Lorg/mozilla/javascript/ast/UpdateExpression;

    .line 4215
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 4216
    .local v0, "op":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    .line 4217
    .local v1, "tt":I
    const/16 v2, 0x2c

    if-eq v1, v2, :cond_1

    const/16 v2, 0x21

    if-eq v1, v2, :cond_1

    const/16 v2, 0x27

    if-eq v1, v2, :cond_1

    const/16 v2, 0x49

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_1

    .line 4222
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getType()I

    move-result v2

    const/16 v3, 0x77

    if-ne v2, v3, :cond_0

    const-string v2, "msg.bad.incr"

    goto :goto_0

    :cond_0
    const-string v2, "msg.bad.decr"

    :goto_0
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4223
    :cond_1
    return-void
.end method

.method private checkCallRequiresActivation(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 3
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4202
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x2c

    const-string v2, "eval"

    if-ne v0, v1, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 4203
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_2

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    .line 4204
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4205
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 4206
    :cond_2
    return-void
.end method

.method private codeBug()Ljava/lang/RuntimeException;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 4816
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->cursor:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget v2, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "ts.cursor="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", ts.tokenBeg="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Kit;->codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private columnNumber()I
    .locals 1

    .line 413
    iget v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenColumn:I

    return v0
.end method

.method private condExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2546
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nullishCoalescingExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2547
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v1, 0x73

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2548
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "qmarkPos":I
    const/4 v3, -0x1

    .line 2554
    .local v3, "colonPos":I
    iget-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2555
    .local v4, "wasInForInit":Z
    const/4 v5, 0x0

    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2558
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2560
    .local v5, "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    iput-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2561
    nop

    .line 2562
    const/16 v6, 0x74

    const-string v7, "msg.no.colon.cond"

    invoke-direct {p0, v6, v7, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2563
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 2564
    .local v2, "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v6

    .local v6, "beg":I
    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v7

    sub-int/2addr v7, v6

    .line 2565
    .local v7, "len":I
    new-instance v8, Lorg/mozilla/javascript/ast/ConditionalExpression;

    invoke-direct {v8, v6, v7}, Lorg/mozilla/javascript/ast/ConditionalExpression;-><init>(II)V

    .line 2566
    .local v8, "ce":Lorg/mozilla/javascript/ast/ConditionalExpression;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v9

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setLineColumnNumber(II)V

    .line 2567
    invoke-virtual {v8, v0}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setTestExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2568
    invoke-virtual {v8, v5}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setTrueExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2569
    invoke-virtual {v8, v2}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setFalseExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2570
    sub-int v9, v1, v6

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setQuestionMarkPosition(I)V

    .line 2571
    sub-int v9, v3, v6

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setColonPosition(I)V

    .line 2572
    move-object v0, v8

    goto :goto_0

    .line 2560
    .end local v2    # "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "beg":I
    .end local v7    # "len":I
    .end local v8    # "ce":Lorg/mozilla/javascript/ast/ConditionalExpression;
    :catchall_0
    move-exception v2

    iput-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2561
    throw v2

    .line 2574
    .end local v1    # "qmarkPos":I
    .end local v3    # "colonPos":I
    .end local v4    # "wasInForInit":Z
    :cond_1
    :goto_0
    return-object v0
.end method

.method private condition()Lorg/mozilla/javascript/Parser$ConditionData;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1238
    new-instance v0, Lorg/mozilla/javascript/Parser$ConditionData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Parser$ConditionData;-><init>(Lorg/mozilla/javascript/Parser-IA;)V

    .line 1240
    .local v0, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    const/16 v1, 0x60

    const-string v2, "msg.no.paren.cond"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iput v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    .line 1242
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1244
    const/16 v1, 0x61

    const-string v2, "msg.no.paren.after.cond"

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iput v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    .line 1248
    :cond_1
    iget-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    instance-of v1, v1, Lorg/mozilla/javascript/ast/Assignment;

    if-eqz v1, :cond_2

    .line 1249
    iget-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1252
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    iget-object v2, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1253
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v2

    .line 1249
    const-string v3, "msg.equal.as.assign"

    const-string v4, ""

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1255
    :cond_2
    return-object v0
.end method

.method private consumeToken()V
    .locals 1

    .line 422
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 423
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getTokenStartLineno()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenLineno:I

    .line 424
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenColumn:I

    .line 425
    return-void
.end method

.method private continueStatement()Lorg/mozilla/javascript/ast/ContinueStatement;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1988
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x86

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1989
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1990
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .local v2, "end":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 1991
    .local v3, "column":I
    const/4 v4, 0x0

    .line 1992
    .local v4, "label":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v5

    const/16 v6, 0x2c

    if-ne v5, v6, :cond_1

    .line 1993
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 1994
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    .line 1998
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;

    move-result-object v5

    .line 1999
    .local v5, "labels":Lorg/mozilla/javascript/ast/LabeledStatement;
    const/4 v6, 0x0

    .line 2000
    .local v6, "target":Lorg/mozilla/javascript/ast/Loop;
    if-nez v5, :cond_4

    if-nez v4, :cond_4

    .line 2001
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    if-eqz v7, :cond_3

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_2

    goto :goto_0

    .line 2004
    :cond_2
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v6, v7

    check-cast v6, Lorg/mozilla/javascript/ast/Loop;

    goto :goto_2

    .line 2002
    :cond_3
    :goto_0
    const-string v7, "msg.continue.outside"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_2

    .line 2007
    :cond_4
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    instance-of v7, v7, Lorg/mozilla/javascript/ast/Loop;

    if-nez v7, :cond_6

    .line 2008
    :cond_5
    const-string v7, "msg.continue.nonloop"

    sub-int v8, v2, v1

    invoke-virtual {p0, v7, v1, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2010
    :cond_6
    if-nez v5, :cond_7

    const/4 v7, 0x0

    goto :goto_1

    :cond_7
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/Loop;

    :goto_1
    move-object v6, v7

    .line 2013
    :goto_2
    if-eqz v4, :cond_8

    .line 2014
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v7

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v8

    invoke-virtual {v4, v7, v8}, Lorg/mozilla/javascript/ast/Name;->setLineColumnNumber(II)V

    .line 2017
    :cond_8
    new-instance v7, Lorg/mozilla/javascript/ast/ContinueStatement;

    sub-int v8, v2, v1

    invoke-direct {v7, v1, v8}, Lorg/mozilla/javascript/ast/ContinueStatement;-><init>(II)V

    .line 2018
    .local v7, "pn":Lorg/mozilla/javascript/ast/ContinueStatement;
    if-eqz v6, :cond_9

    .line 2019
    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ast/ContinueStatement;->setTarget(Lorg/mozilla/javascript/ast/Loop;)V

    .line 2020
    :cond_9
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/ContinueStatement;->setLabel(Lorg/mozilla/javascript/ast/Name;)V

    .line 2021
    invoke-virtual {v7, v0, v3}, Lorg/mozilla/javascript/ast/ContinueStatement;->setLineColumnNumber(II)V

    .line 2022
    return-object v7
.end method

.method private createNameNode()Lorg/mozilla/javascript/ast/Name;
    .locals 2

    .line 4054
    const/4 v0, 0x0

    const/16 v1, 0x2c

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    return-object v0
.end method

.method private createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;
    .locals 6
    .param p1, "checkActivation"    # Z
    .param p2, "token"    # I

    .line 4064
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 4065
    .local v0, "beg":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    .line 4066
    .local v1, "s":Ljava/lang/String;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 4067
    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 4068
    .local v3, "column":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 4069
    iget v0, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 4070
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 4071
    iget v2, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 4072
    iget v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenColumn:I

    .line 4073
    const/4 v4, 0x0

    iput v4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 4074
    iput-object v5, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 4075
    iput v4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 4076
    iput v4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenColumn:I

    .line 4078
    :cond_0
    if-nez v1, :cond_2

    .line 4079
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 4080
    const-string v1, ""

    goto :goto_0

    .line 4082
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 4085
    :cond_2
    :goto_0
    new-instance v4, Lorg/mozilla/javascript/ast/Name;

    invoke-direct {v4, v0, v1}, Lorg/mozilla/javascript/ast/Name;-><init>(ILjava/lang/String;)V

    .line 4086
    .local v4, "name":Lorg/mozilla/javascript/ast/Name;
    invoke-virtual {v4, v2, v3}, Lorg/mozilla/javascript/ast/Name;->setLineColumnNumber(II)V

    .line 4087
    if-eqz p1, :cond_3

    .line 4088
    invoke-virtual {p0, v1, p2}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 4090
    :cond_3
    return-object v4
.end method

.method private createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .param p1, "tt"    # I
    .param p2, "isProperty"    # Z

    .line 4138
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v0

    .line 4139
    .local v0, "s":Ljava/lang/String;
    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    const/16 v2, 0x59

    const/16 v3, 0xc8

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOldOctal()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4140
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    if-ge v1, v3, :cond_0

    if-nez p2, :cond_2

    .line 4141
    :cond_0
    if-ne p1, v2, :cond_1

    .line 4142
    const-string v1, "msg.no.old.octal.bigint"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 4144
    :cond_1
    const-string v1, "msg.no.old.octal.strict"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4148
    :cond_2
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    if-ge v1, v3, :cond_3

    if-nez p2, :cond_7

    .line 4149
    :cond_3
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericBinary()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 4150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0b"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 4151
    :cond_4
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOldOctal()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 4152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 4153
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOctal()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 4154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0o"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 4155
    :cond_6
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericHex()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 4156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4161
    :cond_7
    :goto_1
    if-ne p1, v2, :cond_8

    .line 4162
    new-instance v1, Lorg/mozilla/javascript/ast/BigIntLiteral;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getBigInt()Ljava/math/BigInteger;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/javascript/ast/BigIntLiteral;-><init>(ILjava/lang/String;Ljava/math/BigInteger;)V

    .local v1, "result":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 4164
    .end local v1    # "result":Lorg/mozilla/javascript/ast/AstNode;
    :cond_8
    new-instance v1, Lorg/mozilla/javascript/ast/NumberLiteral;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getNumber()D

    move-result-wide v3

    invoke-direct {v1, v2, v0, v3, v4}, Lorg/mozilla/javascript/ast/NumberLiteral;-><init>(ILjava/lang/String;D)V

    .line 4166
    .restart local v1    # "result":Lorg/mozilla/javascript/ast/AstNode;
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 4167
    return-object v1
.end method

.method private createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;
    .locals 5

    .line 4094
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 4095
    .local v1, "end":I
    new-instance v2, Lorg/mozilla/javascript/ast/StringLiteral;

    sub-int v3, v1, v0

    invoke-direct {v2, v0, v3}, Lorg/mozilla/javascript/ast/StringLiteral;-><init>(II)V

    .line 4096
    .local v2, "s":Lorg/mozilla/javascript/ast/StringLiteral;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v3

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/ast/StringLiteral;->setLineColumnNumber(II)V

    .line 4097
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/StringLiteral;->setValue(Ljava/lang/String;)V

    .line 4098
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getQuoteChar()C

    move-result v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/StringLiteral;->setQuoteCharacter(C)V

    .line 4099
    return-object v2
.end method

.method private createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;
    .locals 2
    .param p1, "pos"    # I

    .line 4131
    new-instance v0, Lorg/mozilla/javascript/ast/TemplateCharacters;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-direct {v0, p1, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;-><init>(II)V

    .line 4132
    .local v0, "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->setValue(Ljava/lang/String;)V

    .line 4133
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getRawString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->setRawValue(Ljava/lang/String;)V

    .line 4134
    return-object v0
.end method

.method private defaultXmlNamespace()Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2170
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x81

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2171
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2172
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 2173
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2174
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    .local v0, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v1

    .local v1, "column":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2176
    .local v2, "pos":I
    const/16 v3, 0x2c

    const/4 v4, 0x1

    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5

    const-string v6, "msg.bad.namespace"

    if-eqz v5, :cond_1

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v7, "xml"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 2177
    :cond_1
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2179
    :cond_2
    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "namespace"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 2180
    :cond_3
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2182
    :cond_4
    const/16 v3, 0x63

    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v3

    if-nez v3, :cond_5

    .line 2183
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2186
    :cond_5
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2187
    .local v3, "e":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v5, Lorg/mozilla/javascript/ast/UnaryExpression;

    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v6

    sub-int/2addr v6, v2

    invoke-direct {v5, v2, v6}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(II)V

    .line 2188
    .local v5, "dxmln":Lorg/mozilla/javascript/ast/UnaryExpression;
    const/16 v6, 0x52

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/ast/UnaryExpression;->setOperator(I)V

    .line 2189
    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/UnaryExpression;->setOperand(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2190
    invoke-virtual {v5, v0, v1}, Lorg/mozilla/javascript/ast/UnaryExpression;->setLineColumnNumber(II)V

    .line 2192
    new-instance v6, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {v6, v5, v4}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2193
    .local v6, "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    return-object v6
.end method

.method private destructuringAssignExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/mozilla/javascript/Parser$ParserException;
        }
    .end annotation

    .line 3319
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3320
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3322
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3320
    return-object v0

    .line 3322
    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3323
    throw v0
.end method

.method private destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/mozilla/javascript/Parser$ParserException;
        }
    .end annotation

    .line 3328
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3329
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->primaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3331
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3329
    return-object v0

    .line 3331
    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3332
    throw v0
.end method

.method private doLoop()Lorg/mozilla/javascript/ast/DoLoop;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1582
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x83

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1583
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1584
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1585
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/DoLoop;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/DoLoop;-><init>(I)V

    .line 1586
    .local v1, "pn":Lorg/mozilla/javascript/ast/DoLoop;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/DoLoop;->setLineColumnNumber(II)V

    .line 1587
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1589
    :try_start_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 1590
    .local v2, "body":Lorg/mozilla/javascript/ast/AstNode;
    const-string v3, "msg.no.while.do"

    const/4 v4, 0x1

    const/16 v5, 0x82

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1591
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v3, v0

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/DoLoop;->setWhilePosition(I)V

    .line 1592
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v3

    .line 1593
    .local v3, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    iget-object v5, v3, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/ast/DoLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1594
    iget v5, v3, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v5, v0

    iget v6, v3, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v6, v0

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/javascript/ast/DoLoop;->setParens(II)V

    .line 1595
    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    .line 1596
    .local v5, "end":I
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1597
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/DoLoop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1599
    .end local v2    # "body":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1600
    nop

    .line 1604
    const/16 v2, 0x5b

    invoke-direct {p0, v2, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1605
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1607
    :cond_1
    sub-int v2, v5, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/DoLoop;->setLength(I)V

    .line 1608
    return-object v1

    .line 1599
    .end local v5    # "end":I
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1600
    throw v2
.end method

.method private enterLoop(Lorg/mozilla/javascript/ast/Loop;)V
    .locals 1
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/Loop;

    .line 510
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    .line 511
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    .line 513
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 515
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_2

    .line 516
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 517
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Label;->setLoop(Lorg/mozilla/javascript/ast/Jump;)V

    .line 524
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getPosition()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/Loop;->setRelative(I)V

    .line 526
    :cond_2
    return-void
.end method

.method private enterSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)V
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/SwitchStatement;

    .line 541
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    .line 542
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 543
    return-void
.end method

.method private eqExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2642
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->relExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2644
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2645
    .local v2, "opPos":I
    sparse-switch v1, :sswitch_data_0

    .line 2660
    goto :goto_2

    .line 2650
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2651
    move v3, v1

    .line 2652
    .local v3, "parseToken":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_1

    .line 2654
    const/16 v4, 0xc

    if-ne v1, v4, :cond_0

    const/16 v3, 0x33

    goto :goto_1

    .line 2655
    :cond_0
    const/16 v4, 0xd

    if-ne v1, v4, :cond_1

    const/16 v3, 0x34

    .line 2657
    :cond_1
    :goto_1
    new-instance v4, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->relExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v4, v3, v0, v5, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v4

    .line 2658
    goto :goto_0

    .line 2662
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    .end local v3    # "parseToken":I
    :goto_2
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xc -> :sswitch_0
        0xd -> :sswitch_0
        0x33 -> :sswitch_0
        0x34 -> :sswitch_0
    .end sparse-switch
.end method

.method private exitLoop()V
    .locals 2

    .line 529
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 530
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 531
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 532
    return-void
.end method

.method private exitSwitch()V
    .locals 2

    .line 546
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 547
    return-void
.end method

.method private expExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2736
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2738
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2739
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2751
    goto :goto_1

    .line 2741
    :pswitch_0
    instance-of v3, v0, Lorg/mozilla/javascript/ast/UnaryExpression;

    if-eqz v3, :cond_0

    .line 2742
    nop

    .line 2744
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v3

    invoke-static {v3}, Lorg/mozilla/javascript/ast/AstNode;->operatorToString(I)Ljava/lang/String;

    move-result-object v3

    .line 2742
    const-string v4, "msg.no.unary.expr.on.left.exp"

    invoke-virtual {p0, v4, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2745
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 2747
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2748
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2749
    goto :goto_0

    .line 2753
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x51
        :pswitch_0
    .end packed-switch
.end method

.method private expr(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .param p1, "allowTrailingComma"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2474
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2475
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    .line 2476
    .local v1, "pos":I
    :goto_0
    const/16 v2, 0x62

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2477
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2478
    .local v4, "opPos":I
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->hasSideEffects()Z

    move-result v5

    if-nez v5, :cond_0

    .line 2479
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v1

    const-string v6, "msg.no.side.effects"

    const-string v7, ""

    invoke-virtual {p0, v6, v7, v1, v5}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 2480
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x4e

    if-ne v5, v6, :cond_1

    const-string v5, "msg.yield.parenthesized"

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2481
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x61

    if-ne v5, v6, :cond_2

    .line 2482
    const/16 v2, 0x1c

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->putIntProp(II)V

    .line 2483
    return-object v0

    .line 2485
    :cond_2
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v3, v2, v0, v5, v4}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2486
    .end local v4    # "opPos":I
    goto :goto_0

    .line 2487
    :cond_3
    return-object v0
.end method

.method private forLoop()Lorg/mozilla/javascript/ast/Loop;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1634
    move-object/from16 v1, p0

    iget v0, v1, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v2, 0x84

    if-eq v0, v2, :cond_0

    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1635
    :cond_0
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1636
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "forPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v3

    .local v3, "lineno":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    .line 1637
    .local v4, "column":I
    const/4 v5, 0x0

    .local v5, "isForEach":Z
    const/4 v6, 0x0

    .local v6, "isForIn":Z
    const/4 v7, 0x0

    .line 1638
    .local v7, "isForOf":Z
    const/4 v8, -0x1

    .local v8, "eachPos":I
    const/4 v9, -0x1

    .local v9, "inPos":I
    const/4 v10, -0x1

    .local v10, "lp":I
    const/4 v11, -0x1

    .line 1639
    .local v11, "rp":I
    const/4 v12, 0x0

    .line 1640
    .local v12, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v13, 0x0

    .line 1641
    .local v13, "cond":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v14, 0x0

    .line 1642
    .local v14, "incr":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v15, 0x0

    .line 1644
    .local v15, "pn":Lorg/mozilla/javascript/ast/Loop;
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/Scope;-><init>()V

    move-object/from16 v16, v0

    .line 1645
    .local v16, "tempScope":Lorg/mozilla/javascript/ast/Scope;
    move/from16 v17, v5

    move-object/from16 v5, v16

    .end local v16    # "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .local v5, "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .local v17, "isForEach":Z
    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1648
    const/16 v0, 0x2c

    move/from16 v16, v6

    .end local v6    # "isForIn":Z
    .local v16, "isForIn":Z
    const/4 v6, 0x1

    :try_start_0
    invoke-direct {v1, v0, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v18
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    const-string v0, "msg.no.paren.for"

    if-eqz v18, :cond_2

    .line 1649
    :try_start_1
    const-string v6, "each"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move/from16 v20, v7

    .end local v7    # "isForOf":Z
    .local v20, "isForOf":Z
    :try_start_2
    iget-object v7, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v6, :cond_1

    .line 1650
    const/4 v6, 0x1

    .line 1651
    .end local v17    # "isForEach":Z
    .local v6, "isForEach":Z
    :try_start_3
    iget-object v7, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-int v8, v7, v2

    goto :goto_1

    .line 1741
    :catchall_0
    move-exception v0

    move/from16 v24, v2

    move/from16 v7, v20

    goto/16 :goto_9

    .line 1653
    .end local v6    # "isForEach":Z
    .restart local v17    # "isForEach":Z
    :cond_1
    :try_start_4
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    .line 1741
    :catchall_1
    move-exception v0

    move/from16 v24, v2

    move/from16 v6, v17

    move/from16 v7, v20

    goto/16 :goto_9

    .end local v20    # "isForOf":Z
    .restart local v7    # "isForOf":Z
    :catchall_2
    move-exception v0

    move/from16 v20, v7

    move/from16 v24, v2

    move/from16 v6, v17

    .end local v7    # "isForOf":Z
    .restart local v20    # "isForOf":Z
    goto/16 :goto_9

    .line 1648
    .end local v20    # "isForOf":Z
    .restart local v7    # "isForOf":Z
    :cond_2
    move/from16 v20, v7

    .line 1657
    .end local v7    # "isForOf":Z
    .restart local v20    # "isForOf":Z
    :goto_0
    move/from16 v6, v17

    .end local v17    # "isForEach":Z
    .restart local v6    # "isForEach":Z
    :goto_1
    const/16 v7, 0x60

    move/from16 v21, v9

    const/4 v9, 0x1

    .end local v9    # "inPos":I
    .local v21, "inPos":I
    :try_start_5
    invoke-direct {v1, v7, v0, v9}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_f

    if-eqz v0, :cond_3

    :try_start_6
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    sub-int v10, v0, v2

    goto :goto_2

    .line 1741
    :catchall_3
    move-exception v0

    move/from16 v24, v2

    move/from16 v7, v20

    move/from16 v9, v21

    goto/16 :goto_9

    .line 1658
    :cond_3
    :goto_2
    :try_start_7
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    move v7, v0

    .line 1660
    .local v7, "tt":I
    invoke-direct {v1, v7}, Lorg/mozilla/javascript/Parser;->forLoopInit(I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    move-object v12, v0

    .line 1661
    const/16 v0, 0x39

    const/4 v9, 0x1

    invoke-direct {v1, v0, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_f

    const/4 v9, 0x0

    if-eqz v0, :cond_4

    .line 1662
    const/16 v16, 0x1

    .line 1663
    :try_start_8
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    sub-int v19, v0, v2

    .line 1664
    .end local v21    # "inPos":I
    .local v19, "inPos":I
    :try_start_9
    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1665
    invoke-direct {v1, v9}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-object v13, v0

    move/from16 v9, v19

    move/from16 v19, v7

    move/from16 v7, v20

    .end local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .local v0, "cond":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_4

    .line 1741
    .end local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "tt":I
    .restart local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_4
    move-exception v0

    move/from16 v24, v2

    move/from16 v9, v19

    move/from16 v7, v20

    goto/16 :goto_9

    .line 1666
    .end local v19    # "inPos":I
    .restart local v7    # "tt":I
    .restart local v21    # "inPos":I
    :cond_4
    :try_start_a
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_f

    const/16 v9, 0xc8

    if-lt v0, v9, :cond_5

    .line 1667
    const/16 v0, 0x2c

    const/4 v9, 0x1

    :try_start_b
    invoke-direct {v1, v0, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "of"

    iget-object v9, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 1668
    invoke-virtual {v9}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    if-eqz v0, :cond_5

    .line 1669
    const/4 v9, 0x1

    .line 1670
    .end local v20    # "isForOf":Z
    .local v9, "isForOf":Z
    :try_start_c
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    sub-int v19, v0, v2

    .line 1671
    .end local v21    # "inPos":I
    .restart local v19    # "inPos":I
    :try_start_d
    invoke-virtual {v1, v12}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1672
    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    move/from16 v13, v19

    move/from16 v19, v7

    move v7, v9

    move v9, v13

    move-object v13, v0

    .end local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_4

    .line 1741
    .end local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "tt":I
    .restart local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_5
    move-exception v0

    move/from16 v24, v2

    move v7, v9

    move/from16 v9, v19

    goto/16 :goto_9

    .end local v19    # "inPos":I
    .restart local v21    # "inPos":I
    :catchall_6
    move-exception v0

    move/from16 v24, v2

    move v7, v9

    move/from16 v9, v21

    goto/16 :goto_9

    .line 1674
    .end local v9    # "isForOf":Z
    .restart local v7    # "tt":I
    .restart local v20    # "isForOf":Z
    :cond_5
    :try_start_e
    const-string v0, "msg.no.semi.for"

    const/16 v9, 0x5b

    move/from16 v19, v7

    const/4 v7, 0x1

    .end local v7    # "tt":I
    .local v19, "tt":I
    invoke-direct {v1, v9, v0, v7}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1675
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_f

    if-ne v0, v9, :cond_6

    .line 1677
    :try_start_f
    new-instance v0, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v7, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/4 v9, 0x1

    invoke-direct {v0, v7, v9}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    move-object v13, v0

    .line 1679
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v0

    iget-object v7, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v7

    invoke-virtual {v13, v0, v7}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_3

    .line 1681
    :cond_6
    const/4 v0, 0x0

    :try_start_10
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .end local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .local v7, "cond":Lorg/mozilla/javascript/ast/AstNode;
    move-object v13, v7

    .line 1684
    .end local v7    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    :goto_3
    const-string v0, "msg.no.semi.for.cond"

    const/16 v7, 0x5b

    const/4 v9, 0x1

    invoke-direct {v1, v7, v0, v9}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1685
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1686
    .local v0, "tmpPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    const/16 v9, 0x61

    if-ne v7, v9, :cond_7

    .line 1687
    :try_start_11
    new-instance v7, Lorg/mozilla/javascript/ast/EmptyExpression;

    const/4 v9, 0x1

    invoke-direct {v7, v0, v9}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    move-object v14, v7

    .line 1689
    iget-object v7, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v7

    iget-object v9, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v9}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v9

    invoke-virtual {v14, v7, v9}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    move/from16 v7, v20

    move/from16 v9, v21

    goto :goto_4

    .line 1691
    :cond_7
    const/4 v7, 0x0

    :try_start_12
    invoke-direct {v1, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_f

    move-object v14, v7

    move/from16 v7, v20

    move/from16 v9, v21

    .line 1695
    .end local v0    # "tmpPos":I
    .end local v20    # "isForOf":Z
    .end local v21    # "inPos":I
    .local v7, "isForOf":Z
    .local v9, "inPos":I
    :goto_4
    :try_start_13
    const-string v0, "msg.no.paren.for.ctrl"
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_e

    move/from16 v22, v11

    move-object/from16 v23, v15

    const/16 v11, 0x61

    const/4 v15, 0x1

    .end local v11    # "rp":I
    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .local v22, "rp":I
    .local v23, "pn":Lorg/mozilla/javascript/ast/Loop;
    :try_start_14
    invoke-direct {v1, v11, v0, v15}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    if-eqz v0, :cond_8

    :try_start_15
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    sub-int v11, v0, v2

    .end local v22    # "rp":I
    .restart local v11    # "rp":I
    goto :goto_5

    .line 1741
    .end local v11    # "rp":I
    .end local v19    # "tt":I
    .restart local v22    # "rp":I
    :catchall_7
    move-exception v0

    move/from16 v24, v2

    move/from16 v11, v22

    move-object/from16 v15, v23

    goto/16 :goto_9

    .line 1695
    .restart local v19    # "tt":I
    :cond_8
    move/from16 v11, v22

    .line 1697
    .end local v22    # "rp":I
    .restart local v11    # "rp":I
    :goto_5
    if-nez v16, :cond_a

    if-eqz v7, :cond_9

    goto :goto_6

    .line 1716
    :cond_9
    :try_start_16
    new-instance v0, Lorg/mozilla/javascript/ast/ForLoop;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/ast/ForLoop;-><init>(I)V

    .line 1717
    .local v0, "fl":Lorg/mozilla/javascript/ast/ForLoop;
    invoke-virtual {v0, v12}, Lorg/mozilla/javascript/ast/ForLoop;->setInitializer(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1718
    invoke-virtual {v0, v13}, Lorg/mozilla/javascript/ast/ForLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1719
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/ast/ForLoop;->setIncrement(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    .line 1720
    move-object v15, v0

    .end local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    move/from16 v24, v2

    goto :goto_8

    .line 1741
    .end local v0    # "fl":Lorg/mozilla/javascript/ast/ForLoop;
    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v19    # "tt":I
    .restart local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_8
    move-exception v0

    move/from16 v24, v2

    move-object/from16 v15, v23

    goto/16 :goto_9

    .line 1698
    .restart local v19    # "tt":I
    :cond_a
    :goto_6
    :try_start_17
    new-instance v0, Lorg/mozilla/javascript/ast/ForInLoop;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/ast/ForInLoop;-><init>(I)V

    .line 1699
    .local v0, "fis":Lorg/mozilla/javascript/ast/ForInLoop;
    instance-of v15, v12, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v15, :cond_b

    .line 1701
    move-object v15, v12

    check-cast v15, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-virtual {v15}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getVariables()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    move/from16 v24, v2

    const/4 v2, 0x1

    .end local v2    # "forPos":I
    .local v24, "forPos":I
    if-le v15, v2, :cond_c

    .line 1702
    :try_start_18
    const-string v2, "msg.mult.index"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_7

    .line 1699
    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    :cond_b
    move/from16 v24, v2

    .line 1705
    .end local v2    # "forPos":I
    .restart local v24    # "forPos":I
    :cond_c
    :goto_7
    if-eqz v7, :cond_d

    if-eqz v6, :cond_d

    .line 1706
    const-string v2, "msg.invalid.for.each"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1708
    :cond_d
    invoke-virtual {v0, v12}, Lorg/mozilla/javascript/ast/ForInLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1709
    invoke-virtual {v0, v13}, Lorg/mozilla/javascript/ast/ForInLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1710
    invoke-virtual {v0, v9}, Lorg/mozilla/javascript/ast/ForInLoop;->setInPosition(I)V

    .line 1711
    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/ast/ForInLoop;->setIsForEach(Z)V

    .line 1712
    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/ast/ForInLoop;->setEachPosition(I)V

    .line 1713
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/ast/ForInLoop;->setIsForOf(Z)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    .line 1714
    nop

    .line 1715
    .end local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .local v0, "pn":Lorg/mozilla/javascript/ast/Loop;
    move-object v15, v0

    .line 1724
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :goto_8
    :try_start_19
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, v15}, Lorg/mozilla/javascript/ast/Scope;->replaceWith(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1725
    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1730
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    .line 1732
    :try_start_1a
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1733
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    sub-int v2, v2, v24

    invoke-virtual {v15, v2}, Lorg/mozilla/javascript/ast/Loop;->setLength(I)V

    .line 1734
    invoke-direct {v1, v15}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1735
    invoke-virtual {v15, v0}, Lorg/mozilla/javascript/ast/Loop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_9

    .line 1737
    .end local v0    # "body":Lorg/mozilla/javascript/ast/AstNode;
    :try_start_1b
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->exitLoop()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_a

    .line 1738
    nop

    .line 1741
    .end local v19    # "tt":I
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v0, v5, :cond_e

    .line 1742
    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1745
    :cond_e
    invoke-virtual {v15, v10, v11}, Lorg/mozilla/javascript/ast/Loop;->setParens(II)V

    .line 1746
    invoke-virtual {v15, v3, v4}, Lorg/mozilla/javascript/ast/Loop;->setLineColumnNumber(II)V

    .line 1747
    return-object v15

    .line 1737
    .restart local v19    # "tt":I
    :catchall_9
    move-exception v0

    :try_start_1c
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1738
    nop

    .end local v3    # "lineno":I
    .end local v4    # "column":I
    .end local v5    # "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v6    # "isForEach":Z
    .end local v7    # "isForOf":Z
    .end local v8    # "eachPos":I
    .end local v9    # "inPos":I
    .end local v10    # "lp":I
    .end local v11    # "rp":I
    .end local v12    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v14    # "incr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v16    # "isForIn":Z
    .end local v24    # "forPos":I
    throw v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_a

    .line 1741
    .end local v19    # "tt":I
    .restart local v3    # "lineno":I
    .restart local v4    # "column":I
    .restart local v5    # "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v6    # "isForEach":Z
    .restart local v7    # "isForOf":Z
    .restart local v8    # "eachPos":I
    .restart local v9    # "inPos":I
    .restart local v10    # "lp":I
    .restart local v11    # "rp":I
    .restart local v12    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v13    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v14    # "incr":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v16    # "isForIn":Z
    .restart local v24    # "forPos":I
    :catchall_a
    move-exception v0

    goto :goto_9

    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_b
    move-exception v0

    move-object/from16 v15, v23

    goto :goto_9

    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    :catchall_c
    move-exception v0

    move/from16 v24, v2

    move-object/from16 v15, v23

    .end local v2    # "forPos":I
    .restart local v24    # "forPos":I
    goto :goto_9

    .end local v11    # "rp":I
    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    .restart local v22    # "rp":I
    :catchall_d
    move-exception v0

    move/from16 v24, v2

    move/from16 v11, v22

    move-object/from16 v15, v23

    .end local v2    # "forPos":I
    .restart local v24    # "forPos":I
    goto :goto_9

    .end local v22    # "rp":I
    .end local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    .restart local v11    # "rp":I
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_e
    move-exception v0

    move/from16 v24, v2

    move/from16 v22, v11

    move-object/from16 v23, v15

    .end local v2    # "forPos":I
    .end local v11    # "rp":I
    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v22    # "rp":I
    .restart local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v24    # "forPos":I
    goto :goto_9

    .end local v7    # "isForOf":Z
    .end local v9    # "inPos":I
    .end local v22    # "rp":I
    .end local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    .restart local v11    # "rp":I
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v20    # "isForOf":Z
    .restart local v21    # "inPos":I
    :catchall_f
    move-exception v0

    move/from16 v24, v2

    move/from16 v22, v11

    move-object/from16 v23, v15

    move/from16 v7, v20

    move/from16 v9, v21

    .end local v2    # "forPos":I
    .end local v11    # "rp":I
    .end local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v22    # "rp":I
    .restart local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v24    # "forPos":I
    goto :goto_9

    .end local v6    # "isForEach":Z
    .end local v20    # "isForOf":Z
    .end local v21    # "inPos":I
    .end local v22    # "rp":I
    .end local v23    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v24    # "forPos":I
    .restart local v2    # "forPos":I
    .restart local v7    # "isForOf":Z
    .restart local v9    # "inPos":I
    .restart local v11    # "rp":I
    .restart local v15    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v17    # "isForEach":Z
    :catchall_10
    move-exception v0

    move/from16 v24, v2

    move/from16 v20, v7

    move/from16 v21, v9

    move/from16 v22, v11

    move-object/from16 v23, v15

    move/from16 v6, v17

    .end local v2    # "forPos":I
    .end local v17    # "isForEach":Z
    .restart local v6    # "isForEach":Z
    .restart local v24    # "forPos":I
    :goto_9
    iget-object v2, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v2, v5, :cond_f

    .line 1742
    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1744
    :cond_f
    throw v0
.end method

.method private forLoopInit(I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .param p1, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1752
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1753
    const/4 v2, 0x0

    .line 1754
    .local v2, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v3, 0x5b

    if-ne p1, v3, :cond_0

    .line 1755
    new-instance v3, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v3, v4, v0}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    .line 1757
    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .local v3, "init":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v0

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v2

    invoke-virtual {v3, v0, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    goto :goto_1

    .line 1758
    .end local v3    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/16 v0, 0x87

    if-eq p1, v0, :cond_2

    const/16 v0, 0xa7

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 1762
    :cond_1
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    move-object v3, v0

    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "init":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1759
    .end local v3    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1760
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v0

    .line 1764
    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    nop

    .line 1766
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1764
    return-object v3

    .line 1766
    .end local v3    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1767
    throw v0
.end method

.method private function(I)Lorg/mozilla/javascript/ast/FunctionNode;
    .locals 1
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 936
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    return-object v0
.end method

.method private function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;
    .locals 18
    .param p1, "type"    # I
    .param p2, "isMethodDefiniton"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 940
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    const/4 v0, 0x0

    .line 941
    .local v0, "isGenerator":Z
    move/from16 v4, p1

    .line 942
    .local v4, "syntheticType":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v5

    .line 943
    .local v5, "baseLineno":I
    iget-object v6, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 944
    .local v6, "functionSourceStart":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v7

    .line 945
    .local v7, "functionStartColumn":I
    const/4 v8, 0x0

    .line 946
    .local v8, "name":Lorg/mozilla/javascript/ast/Name;
    const/4 v9, 0x0

    .line 949
    .local v9, "memberExprNode":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/16 v10, 0x2c

    const/4 v11, 0x1

    invoke-direct {v1, v10, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v12

    const/4 v13, 0x0

    const-string v14, "msg.no.paren.parms"

    const/16 v15, 0x60

    if-eqz v12, :cond_5

    .line 950
    invoke-direct {v1, v11, v10}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v8

    .line 951
    iget-boolean v10, v1, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v10, :cond_2

    .line 952
    invoke-virtual {v8}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v10

    .line 953
    .local v10, "id":Ljava/lang/String;
    const-string v12, "eval"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    const-string v12, "arguments"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 954
    :cond_1
    const-string v12, "msg.bad.id.strict"

    invoke-virtual {v1, v12, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    .end local v10    # "id":Ljava/lang/String;
    :cond_2
    invoke-direct {v1, v15, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v10

    if-nez v10, :cond_4

    .line 958
    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->isAllowMemberExprAsFunctionName()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 959
    move-object v10, v8

    .line 960
    .local v10, "memberExprHead":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v8, 0x0

    .line 961
    invoke-direct {v1, v13, v10}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 963
    .end local v10    # "memberExprHead":Lorg/mozilla/javascript/ast/AstNode;
    :cond_3
    invoke-direct {v1, v15, v14, v11}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-object v10, v9

    move-object v9, v8

    move v8, v0

    goto :goto_0

    .line 957
    :cond_4
    move-object v10, v9

    move-object v9, v8

    move v8, v0

    goto :goto_0

    .line 965
    :cond_5
    invoke-direct {v1, v15, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v10

    if-eqz v10, :cond_6

    move-object v10, v9

    move-object v9, v8

    move v8, v0

    goto :goto_0

    .line 967
    :cond_6
    const/16 v10, 0x17

    invoke-direct {v1, v10, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v10

    if-eqz v10, :cond_7

    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 968
    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v10

    const/16 v12, 0xc8

    if-lt v10, v12, :cond_7

    .line 970
    const/4 v0, 0x1

    .line 971
    nop

    .line 982
    if-nez v0, :cond_0

    move-object v10, v9

    move-object v9, v8

    move v8, v0

    goto :goto_0

    .line 973
    :cond_7
    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v10}, Lorg/mozilla/javascript/CompilerEnvirons;->isAllowMemberExprAsFunctionName()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 977
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 979
    :cond_8
    invoke-direct {v1, v15, v14, v11}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 981
    move-object v10, v9

    move-object v9, v8

    move v8, v0

    .line 983
    .end local v0    # "isGenerator":Z
    .local v8, "isGenerator":Z
    .local v9, "name":Lorg/mozilla/javascript/ast/Name;
    .local v10, "memberExprNode":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    iget v0, v1, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/4 v11, -0x1

    if-ne v0, v15, :cond_9

    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    goto :goto_1

    :cond_9
    move v0, v11

    :goto_1
    move v12, v0

    .line 985
    .local v12, "lpPos":I
    if-eqz v10, :cond_a

    .line 986
    const/4 v4, 0x2

    .line 989
    :cond_a
    const/4 v0, 0x2

    if-eq v4, v0, :cond_b

    if-eqz v9, :cond_b

    .line 991
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 993
    const/16 v0, 0x7a

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v0, v13}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 996
    :cond_b
    new-instance v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v0, v6, v9}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>(ILorg/mozilla/javascript/ast/Name;)V

    move-object v13, v0

    .line 997
    .local v13, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v13, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setMethodDefinition(Z)V

    .line 998
    invoke-virtual {v13, v2}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 999
    if-eqz v8, :cond_c

    .line 1000
    invoke-virtual {v13}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsES6Generator()V

    .line 1002
    :cond_c
    if-eq v12, v11, :cond_d

    sub-int v0, v12, v6

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setLp(I)V

    .line 1004
    :cond_d
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v0

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1006
    new-instance v0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v0, v1, v13}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    move-object v11, v0

    .line 1007
    .local v11, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    iget-boolean v14, v1, Lorg/mozilla/javascript/Parser;->insideMethod:Z

    .line 1008
    .local v14, "wasInsideMethod":Z
    iput-boolean v3, v1, Lorg/mozilla/javascript/Parser;->insideMethod:Z

    .line 1010
    :try_start_0
    invoke-direct {v1, v13}, Lorg/mozilla/javascript/Parser;->parseFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 1011
    invoke-direct {v1, v2, v13}, Lorg/mozilla/javascript/Parser;->parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1012
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1013
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v15

    add-int/2addr v15, v6

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v16

    add-int v15, v15, v16

    .line 1014
    .local v15, "end":I
    invoke-virtual {v13, v6, v15}, Lorg/mozilla/javascript/ast/FunctionNode;->setRawSourceBounds(II)V

    .line 1015
    move-object/from16 v16, v0

    .end local v0    # "body":Lorg/mozilla/javascript/ast/AstNode;
    .local v16, "body":Lorg/mozilla/javascript/ast/AstNode;
    sub-int v0, v15, v6

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setLength(I)V

    .line 1017
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v13}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->hasConsistentReturnUsage()Z

    move-result v0

    if-nez v0, :cond_10

    .line 1019
    if-eqz v9, :cond_e

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v0

    if-lez v0, :cond_e

    .line 1020
    const-string v0, "msg.no.return.value"

    goto :goto_2

    .line 1021
    :cond_e
    const-string v0, "msg.anon.no.return.value"

    :goto_2
    nop

    .line 1022
    .local v0, "msg":Ljava/lang/String;
    if-nez v9, :cond_f

    const-string v17, ""

    goto :goto_3

    :cond_f
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v17

    :goto_3
    move-object/from16 v2, v17

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1025
    .end local v0    # "msg":Ljava/lang/String;
    .end local v15    # "end":I
    .end local v16    # "body":Lorg/mozilla/javascript/ast/AstNode;
    :cond_10
    invoke-virtual {v11}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1026
    iput-boolean v14, v1, Lorg/mozilla/javascript/Parser;->insideMethod:Z

    .line 1027
    nop

    .line 1029
    if-eqz v10, :cond_11

    .line 1031
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1032
    invoke-virtual {v13, v10}, Lorg/mozilla/javascript/ast/FunctionNode;->setMemberExprNode(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1044
    :cond_11
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 1045
    invoke-virtual {v13, v5, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->setLineColumnNumber(II)V

    .line 1046
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setEndLineno(I)V

    .line 1052
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1053
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v13, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1055
    :cond_12
    return-object v13

    .line 1025
    :catchall_0
    move-exception v0

    invoke-virtual {v11}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1026
    iput-boolean v14, v1, Lorg/mozilla/javascript/Parser;->insideMethod:Z

    .line 1027
    throw v0
.end method

.method private generatorExpression(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3676
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    return-object v0
.end method

.method private generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .param p3, "inFunctionParams"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3682
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3683
    .local v0, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;>;"
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    const/16 v2, 0x84

    if-ne v1, v2, :cond_0

    .line 3684
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->generatorExpressionLoop()Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3686
    :cond_0
    const/4 v1, -0x1

    .line 3687
    .local v1, "ifPos":I
    const/4 v2, 0x0

    .line 3688
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x7d

    if-ne v3, v4, :cond_1

    .line 3689
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3690
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v3, p2

    .line 3691
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 3693
    :cond_1
    if-nez p3, :cond_2

    .line 3694
    const-string v3, "msg.no.paren.let"

    const/4 v4, 0x1

    const/16 v5, 0x61

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3696
    :cond_2
    new-instance v3, Lorg/mozilla/javascript/ast/GeneratorExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, p2

    invoke-direct {v3, p2, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;-><init>(II)V

    .line 3697
    .local v3, "pn":Lorg/mozilla/javascript/ast/GeneratorExpression;
    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setResult(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3698
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setLoops(Ljava/util/List;)V

    .line 3699
    if-eqz v2, :cond_3

    .line 3700
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setIfPosition(I)V

    .line 3701
    iget-object v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilter(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3702
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilterLp(I)V

    .line 3703
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilterRp(I)V

    .line 3705
    :cond_3
    return-object v3
.end method

.method private generatorExpressionLoop()Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3709
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    const/16 v1, 0x84

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3710
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3711
    .local v0, "pos":I
    const/4 v1, -0x1

    .local v1, "lp":I
    const/4 v2, -0x1

    .local v2, "rp":I
    const/4 v3, -0x1

    .line 3712
    .local v3, "inPos":I
    new-instance v4, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;-><init>(I)V

    .line 3714
    .local v4, "pn":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 3716
    :try_start_0
    const-string v5, "msg.no.paren.for"

    const/4 v6, 0x1

    const/16 v7, 0x60

    invoke-direct {p0, v7, v5, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3717
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v5, v0

    .line 3720
    :cond_1
    const/4 v5, 0x0

    .line 3721
    .local v5, "iter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    .line 3733
    const-string v7, "msg.bad.var"

    goto :goto_0

    .line 3725
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    move-object v5, v7

    .line 3726
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3727
    goto :goto_1

    .line 3729
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3730
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v7

    move-object v5, v7

    .line 3731
    goto :goto_1

    .line 3733
    :goto_0
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3738
    :goto_1
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v7

    const/16 v8, 0x2c

    if-ne v7, v8, :cond_2

    .line 3739
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xa7

    invoke-virtual {p0, v8, v7, v6}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 3742
    :cond_2
    const-string v7, "msg.in.after.for.name"

    const/16 v8, 0x39

    invoke-direct {p0, v8, v7, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v3, v7, v0

    .line 3743
    :cond_3
    const/4 v7, 0x0

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 3744
    .local v7, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const-string v8, "msg.no.paren.for.ctrl"

    const/16 v9, 0x61

    invoke-direct {p0, v9, v8, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v6, v0

    .line 3746
    :cond_4
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v6, v0

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setLength(I)V

    .line 3747
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3748
    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3749
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setInPosition(I)V

    .line 3750
    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setParens(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3751
    nop

    .line 3753
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3751
    return-object v4

    .line 3753
    .end local v5    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "obj":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v5

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3754
    throw v5

    nop

    :sswitch_data_0
    .sparse-switch
        0x2c -> :sswitch_1
        0x5c -> :sswitch_0
        0x5e -> :sswitch_0
    .end sparse-switch
.end method

.method private getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;
    .locals 2

    .line 358
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 359
    .local v0, "saved":Lorg/mozilla/javascript/ast/Comment;
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 360
    return-object v0
.end method

.method private static getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;
    .locals 2
    .param p0, "n"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 773
    instance-of v0, p0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v0, :cond_0

    .line 774
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 775
    .local v0, "e":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v1, v0, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v1, :cond_0

    .line 776
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 779
    .end local v0    # "e":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 3
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1620
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1621
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v1, 0xaf

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 1622
    move-object v1, v0

    .line 1623
    .local v1, "commentNode":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1624
    if-eqz p1, :cond_0

    .line 1625
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_0

    .line 1627
    :cond_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1630
    .end local v1    # "commentNode":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    :goto_0
    return-object v0
.end method

.method private static getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I
    .locals 2
    .param p0, "n"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 338
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method static getPropKey(Lorg/mozilla/javascript/Node;)Ljava/lang/Object;
    .locals 2
    .param p0, "id"    # Lorg/mozilla/javascript/Node;

    .line 4549
    instance-of v0, p0, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_0

    .line 4550
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 4551
    .local v0, "s":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 4552
    .local v0, "key":Ljava/lang/Object;
    goto :goto_0

    .end local v0    # "key":Ljava/lang/Object;
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v0, :cond_1

    .line 4553
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 4554
    .local v0, "s":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 4555
    .local v0, "key":Ljava/lang/Object;
    goto :goto_0

    .end local v0    # "key":Ljava/lang/Object;
    :cond_1
    instance-of v0, p0, Lorg/mozilla/javascript/ast/NumberLiteral;

    if-eqz v0, :cond_2

    .line 4556
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v0

    .line 4557
    .local v0, "n":D
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(D)Ljava/lang/Object;

    move-result-object v0

    .line 4558
    .local v0, "key":Ljava/lang/Object;
    goto :goto_0

    .end local v0    # "key":Ljava/lang/Object;
    :cond_2
    instance-of v0, p0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    if-eqz v0, :cond_3

    .line 4559
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->getMethodName()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->getPropKey(Lorg/mozilla/javascript/Node;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "key":Ljava/lang/Object;
    goto :goto_0

    .line 4561
    .end local v0    # "key":Ljava/lang/Object;
    :cond_3
    const/4 v0, 0x0

    .line 4563
    .restart local v0    # "key":Ljava/lang/Object;
    :goto_0
    return-object v0
.end method

.method private ifStatement()Lorg/mozilla/javascript/ast/IfStatement;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1450
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1451
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1452
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .local v1, "lineno":I
    const/4 v2, -0x1

    .local v2, "elsePos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 1453
    .local v3, "column":I
    new-instance v4, Lorg/mozilla/javascript/ast/IfStatement;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/ast/IfStatement;-><init>(I)V

    .line 1454
    .local v4, "pn":Lorg/mozilla/javascript/ast/IfStatement;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v5

    .line 1455
    .local v5, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .local v6, "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v7, 0x0

    .line 1456
    .local v7, "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v8, 0x7e

    const/4 v9, 0x1

    invoke-direct {p0, v8, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1457
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v8

    .line 1458
    .local v8, "tt":I
    const/16 v10, 0xaf

    if-ne v8, v10, :cond_1

    .line 1459
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v11, v9

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v4, v9}, Lorg/mozilla/javascript/ast/IfStatement;->setElseKeyWordInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1460
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1462
    :cond_1
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v9, v0

    .line 1463
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 1465
    .end local v8    # "tt":I
    :cond_2
    if-eqz v7, :cond_3

    move-object v8, v7

    goto :goto_0

    :cond_3
    move-object v8, v6

    :goto_0
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v8

    .line 1466
    .local v8, "end":I
    sub-int v9, v8, v0

    invoke-virtual {v4, v9}, Lorg/mozilla/javascript/ast/IfStatement;->setLength(I)V

    .line 1467
    iget-object v9, v5, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v4, v9}, Lorg/mozilla/javascript/ast/IfStatement;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1468
    iget v9, v5, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v9, v0

    iget v10, v5, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v10, v0

    invoke-virtual {v4, v9, v10}, Lorg/mozilla/javascript/ast/IfStatement;->setParens(II)V

    .line 1469
    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/ast/IfStatement;->setThenPart(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1470
    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/ast/IfStatement;->setElsePart(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1471
    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/IfStatement;->setElsePosition(I)V

    .line 1472
    invoke-virtual {v4, v1, v3}, Lorg/mozilla/javascript/ast/IfStatement;->setLineColumnNumber(II)V

    .line 1473
    return-object v4
.end method

.method private static isNotValidSimpleAssignmentTarget(Lorg/mozilla/javascript/ast/AstNode;)Z
    .locals 2
    .param p0, "pn"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 2540
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_0

    .line 2541
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/PropertyGet;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->isNotValidSimpleAssignmentTarget(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v0

    return v0

    .line 2542
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0xba

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private let(ZI)Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .param p1, "isStatement"    # Z
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2367
    new-instance v0, Lorg/mozilla/javascript/ast/LetNode;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/ast/LetNode;-><init>(I)V

    .line 2368
    .local v0, "pn":Lorg/mozilla/javascript/ast/LetNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/ast/LetNode;->setLineColumnNumber(II)V

    .line 2369
    const/16 v1, 0x60

    const-string v2, "msg.no.paren.after.let"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, p2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/LetNode;->setLp(I)V

    .line 2370
    :cond_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 2372
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/16 v2, 0xa7

    invoke-direct {p0, v2, v1, p1}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v1

    .line 2373
    .local v1, "vars":Lorg/mozilla/javascript/ast/VariableDeclaration;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/LetNode;->setVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)V

    .line 2374
    const-string v4, "msg.no.paren.let"

    const/16 v5, 0x61

    invoke-direct {p0, v5, v4, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2375
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v4, p2

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/LetNode;->setRp(I)V

    .line 2377
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    const/16 v5, 0x5e

    if-ne v4, v5, :cond_2

    .line 2379
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2380
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2381
    .local v4, "beg":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statements()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2382
    .local v5, "stmt":Lorg/mozilla/javascript/ast/AstNode;
    const-string v6, "msg.no.curly.let"

    const/16 v7, 0x5f

    invoke-direct {p0, v7, v6, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2383
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v3, v4

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 2384
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v3, p2

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/LetNode;->setLength(I)V

    .line 2385
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/LetNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2386
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/LetNode;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2387
    nop

    .end local v4    # "beg":I
    .end local v5    # "stmt":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 2389
    :cond_2
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2390
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, p2

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/LetNode;->setLength(I)V

    .line 2391
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/LetNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2392
    if-eqz p1, :cond_4

    .line 2394
    new-instance v5, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_0

    :cond_3
    move v3, v2

    :goto_0
    invoke-direct {v5, v0, v3}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2395
    .local v5, "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LetNode;->getLineno()I

    move-result v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LetNode;->getColumn()I

    move-result v3

    invoke-virtual {v5, v2, v3}, Lorg/mozilla/javascript/ast/ExpressionStatement;->setLineColumnNumber(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2396
    nop

    .line 2400
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2396
    return-object v5

    .line 2400
    .end local v1    # "vars":Lorg/mozilla/javascript/ast/VariableDeclaration;
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2401
    nop

    .line 2402
    return-object v0

    .line 2400
    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2401
    throw v1
.end method

.method private letStatement()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2050
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0xa7

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2051
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2052
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    .local v0, "lineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 2054
    .local v3, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    const/16 v5, 0x60

    const/4 v6, 0x1

    if-ne v4, v5, :cond_1

    .line 2055
    invoke-direct {p0, v6, v2}, Lorg/mozilla/javascript/Parser;->let(ZI)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 2057
    .end local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    invoke-direct {p0, v1, v2, v6}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v1

    .line 2059
    .restart local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-virtual {v1, v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2060
    return-object v1
.end method

.method private lineBeginningFor(I)I
    .locals 5
    .param p1, "pos"    # I

    .line 4254
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 4255
    return v1

    .line 4257
    :cond_0
    const/4 v0, 0x0

    if-gtz p1, :cond_1

    .line 4258
    return v0

    .line 4260
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    .line 4261
    .local v2, "buf":[C
    array-length v3, v2

    if-lt p1, v3, :cond_2

    .line 4262
    array-length v3, v2

    add-int/lit8 p1, v3, -0x1

    .line 4264
    :cond_2
    :goto_0
    add-int/2addr p1, v1

    if-ltz p1, :cond_4

    .line 4265
    aget-char v3, v2, p1

    .line 4266
    .local v3, "c":C
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 4267
    add-int/lit8 v0, p1, 0x1

    return v0

    .line 4269
    .end local v3    # "c":C
    :cond_3
    goto :goto_0

    .line 4270
    :cond_4
    return v0
.end method

.method private lineNumber()I
    .locals 1

    .line 409
    iget v0, p0, Lorg/mozilla/javascript/Parser;->lastTokenLineno:I

    return v0
.end method

.method private makeElemGet(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ElementGet;
    .locals 7
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "lb"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3196
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    .line 3197
    .local v0, "pos":I
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 3198
    .local v1, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v1}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    .line 3199
    .local v2, "end":I
    const/4 v3, -0x1

    .line 3200
    .local v3, "rb":I
    const-string v4, "msg.no.bracket.index"

    const/4 v5, 0x1

    const/16 v6, 0x5d

    invoke-direct {p0, v6, v4, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 3201
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3202
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3204
    :cond_0
    new-instance v4, Lorg/mozilla/javascript/ast/ElementGet;

    sub-int v5, v2, v0

    invoke-direct {v4, v0, v5}, Lorg/mozilla/javascript/ast/ElementGet;-><init>(II)V

    .line 3205
    .local v4, "g":Lorg/mozilla/javascript/ast/ElementGet;
    invoke-virtual {v4, p1}, Lorg/mozilla/javascript/ast/ElementGet;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3206
    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/ast/ElementGet;->setElement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3207
    invoke-virtual {v4, p2, v3}, Lorg/mozilla/javascript/ast/ElementGet;->setParens(II)V

    .line 3208
    return-object v4
.end method

.method private makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;
    .locals 4

    .line 4226
    new-instance v0, Lorg/mozilla/javascript/ast/ErrorNode;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ast/ErrorNode;-><init>(II)V

    .line 4227
    .local v0, "pn":Lorg/mozilla/javascript/ast/ErrorNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/ast/ErrorNode;->setLineColumnNumber(II)V

    .line 4228
    return-object v0
.end method

.method private makeFunctionCall(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/FunctionCall;
    .locals 4
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .param p3, "isOptionalChain"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3042
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3043
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Parser;->checkCallRequiresActivation(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3044
    new-instance v0, Lorg/mozilla/javascript/ast/FunctionCall;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/ast/FunctionCall;-><init>(I)V

    .line 3045
    .local v0, "f":Lorg/mozilla/javascript/ast/FunctionCall;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/FunctionCall;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3046
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, p2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionCall;->setLp(I)V

    .line 3047
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->argumentList()Ljava/util/List;

    move-result-object v1

    .line 3048
    .local v1, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_0

    const-string v2, "msg.too.many.function.args"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3049
    :cond_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionCall;->setArguments(Ljava/util/List;)V

    .line 3050
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, p2

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/FunctionCall;->setRp(I)V

    .line 3051
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, p2

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/FunctionCall;->setLength(I)V

    .line 3052
    if-eqz p3, :cond_1

    .line 3053
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionCall;->markIsOptionalCall()V

    .line 3055
    :cond_1
    return-object v0
.end method

.method private matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1937
    const/4 v0, 0x0

    .line 1939
    .local v0, "label":Lorg/mozilla/javascript/ast/LabeledStatement;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v1

    const/16 v2, 0x2c

    if-ne v1, v2, :cond_1

    .line 1940
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1941
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 1942
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 1944
    :cond_0
    if-nez v0, :cond_1

    .line 1945
    const-string v1, "msg.undef.label"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1949
    :cond_1
    return-object v0
.end method

.method private matchToken(IZ)Z
    .locals 2
    .param p1, "toMatch"    # I
    .param p2, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 435
    .local v0, "tt":I
    :goto_0
    const/16 v1, 0xaf

    if-ne v0, v1, :cond_0

    if-eqz p2, :cond_0

    .line 436
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 437
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    goto :goto_0

    .line 439
    :cond_0
    if-eq v0, p1, :cond_1

    .line 440
    const/4 v1, 0x0

    return v1

    .line 442
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 443
    const/4 v1, 0x1

    return v1
.end method

.method private memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 13
    .param p1, "allowCallSyntax"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2919
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2922
    .local v0, "tt":I
    const/16 v1, 0x1e

    if-eq v0, v1, :cond_0

    .line 2923
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->primaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 2925
    .end local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2926
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 2927
    .local v3, "column":I
    new-instance v4, Lorg/mozilla/javascript/ast/NewExpression;

    invoke-direct {v4, v1}, Lorg/mozilla/javascript/ast/NewExpression;-><init>(I)V

    .line 2929
    .local v4, "nx":Lorg/mozilla/javascript/ast/NewExpression;
    const/4 v5, 0x0

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2930
    .local v5, "target":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v5}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v6

    .line 2931
    .local v6, "end":I
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/NewExpression;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2932
    invoke-virtual {v4, v2, v3}, Lorg/mozilla/javascript/ast/NewExpression;->setLineColumnNumber(II)V

    .line 2934
    const/4 v7, -0x1

    .line 2935
    .local v7, "lp":I
    const/16 v8, 0x60

    const/4 v9, 0x1

    invoke-direct {p0, v8, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 2936
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2937
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->argumentList()Ljava/util/List;

    move-result-object v8

    .line 2938
    .local v8, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    if-eqz v8, :cond_1

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    const/high16 v11, 0x10000

    if-le v10, v11, :cond_1

    .line 2939
    const-string v10, "msg.too.many.constructor.args"

    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2940
    :cond_1
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2941
    .local v10, "rp":I
    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v11, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2942
    if-eqz v8, :cond_2

    invoke-virtual {v4, v8}, Lorg/mozilla/javascript/ast/NewExpression;->setArguments(Ljava/util/List;)V

    .line 2943
    :cond_2
    sub-int v11, v7, v1

    sub-int v12, v10, v1

    invoke-virtual {v4, v11, v12}, Lorg/mozilla/javascript/ast/NewExpression;->setParens(II)V

    .line 2950
    .end local v8    # "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v10    # "rp":I
    :cond_3
    const/16 v8, 0x5e

    invoke-direct {p0, v8, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 2951
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v8

    .line 2952
    .local v8, "initializer":Lorg/mozilla/javascript/ast/ObjectLiteral;
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v6

    .line 2953
    invoke-virtual {v4, v8}, Lorg/mozilla/javascript/ast/NewExpression;->setInitializer(Lorg/mozilla/javascript/ast/ObjectLiteral;)V

    .line 2955
    .end local v8    # "initializer":Lorg/mozilla/javascript/ast/ObjectLiteral;
    :cond_4
    sub-int v8, v6, v1

    invoke-virtual {v4, v8}, Lorg/mozilla/javascript/ast/NewExpression;->setLength(I)V

    .line 2956
    move-object v8, v4

    move-object v1, v8

    .line 2958
    .end local v2    # "lineno":I
    .end local v3    # "column":I
    .end local v4    # "nx":Lorg/mozilla/javascript/ast/NewExpression;
    .end local v5    # "target":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "end":I
    .end local v7    # "lp":I
    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2
.end method

.method private memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "allowCallSyntax"    # Z
    .param p2, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2971
    if-nez p2, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2972
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    .line 2974
    .local v0, "pos":I
    const/4 v1, 0x0

    .line 2977
    .local v1, "isOptionalChain":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 2978
    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 2979
    .local v3, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    .line 2980
    .local v4, "tt":I
    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v4, :sswitch_data_0

    .line 3034
    goto/16 :goto_4

    .line 3030
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3031
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/Parser;->taggedTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p2

    .line 3032
    goto/16 :goto_3

    .line 3022
    :sswitch_1
    iget v5, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 3023
    .local v5, "currentFlagTOken":I
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    .line 3024
    nop

    .line 3025
    iget v6, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    const/high16 v7, 0x10000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1

    .line 3026
    iget v6, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    goto :goto_1

    .line 3027
    :cond_1
    move v6, v5

    :goto_1
    iput v6, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 3028
    goto :goto_3

    .line 2989
    .end local v5    # "currentFlagTOken":I
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2990
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v7, "opPos":I
    const/4 v8, -0x1

    .line 2991
    .local v8, "rp":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 2992
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2993
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 2994
    .local v6, "filter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v6}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    .line 2995
    .local v9, "end":I
    const/16 v10, 0x61

    const-string v11, "msg.no.paren"

    invoke-direct {p0, v10, v11, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2996
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2997
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2999
    :cond_2
    new-instance v5, Lorg/mozilla/javascript/ast/XmlDotQuery;

    sub-int v10, v9, v0

    invoke-direct {v5, v0, v10}, Lorg/mozilla/javascript/ast/XmlDotQuery;-><init>(II)V

    .line 3000
    .local v5, "q":Lorg/mozilla/javascript/ast/XmlDotQuery;
    invoke-virtual {v5, p2}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3001
    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3002
    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setOperatorPosition(I)V

    .line 3003
    sub-int v10, v8, v0

    invoke-virtual {v5, v10}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setRp(I)V

    .line 3004
    invoke-virtual {v5, v2, v3}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setLineColumnNumber(II)V

    .line 3005
    move-object p2, v5

    .line 3006
    goto :goto_3

    .line 2984
    .end local v5    # "q":Lorg/mozilla/javascript/ast/XmlDotQuery;
    .end local v6    # "filter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "opPos":I
    .end local v8    # "rp":I
    .end local v9    # "end":I
    :sswitch_3
    const/16 v7, 0xba

    if-ne v4, v7, :cond_3

    goto :goto_2

    :cond_3
    move v5, v6

    :goto_2
    or-int/2addr v1, v5

    .line 2985
    invoke-direct {p0, v4, p2, v1}, Lorg/mozilla/javascript/Parser;->propertyAccess(ILorg/mozilla/javascript/ast/AstNode;Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p2

    .line 2986
    goto :goto_3

    .line 3014
    :sswitch_4
    if-nez p1, :cond_4

    .line 3015
    goto :goto_4

    .line 3017
    :cond_4
    invoke-direct {p0, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->makeFunctionCall(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/FunctionCall;

    move-result-object p2

    .line 3018
    goto :goto_3

    .line 3009
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3010
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, p2, v5}, Lorg/mozilla/javascript/Parser;->makeElemGet(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ElementGet;

    move-result-object p2

    .line 3011
    nop

    .line 3036
    .end local v4    # "tt":I
    :goto_3
    goto/16 :goto_0

    .line 3037
    :goto_4
    return-object p2

    nop

    :sswitch_data_0
    .sparse-switch
        0x5c -> :sswitch_5
        0x60 -> :sswitch_4
        0x79 -> :sswitch_3
        0x9d -> :sswitch_3
        0xa0 -> :sswitch_2
        0xaf -> :sswitch_1
        0xb4 -> :sswitch_0
        0xba -> :sswitch_3
    .end sparse-switch
.end method

.method private methodDefinition(ILorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/ObjectProperty;
    .locals 5
    .param p1, "pos"    # I
    .param p2, "propName"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p3, "entryKind"    # I
    .param p4, "isGenerator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4022
    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    .line 4024
    .local v0, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 4025
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 4026
    const-string v2, "msg.bad.prop"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4028
    :cond_0
    new-instance v2, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v2, p1}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>(I)V

    .line 4029
    .local v2, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    sparse-switch p3, :sswitch_data_0

    goto :goto_0

    .line 4039
    :sswitch_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsNormalMethod()V

    .line 4040
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsNormalMethod()V

    .line 4041
    if-eqz p4, :cond_1

    .line 4042
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsES6Generator()V

    goto :goto_0

    .line 4035
    :sswitch_1
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsSetterMethod()V

    .line 4036
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsSetterMethod()V

    .line 4037
    goto :goto_0

    .line 4031
    :sswitch_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsGetterMethod()V

    .line 4032
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsGetterMethod()V

    .line 4033
    nop

    .line 4046
    :cond_1
    :goto_0
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v3

    .line 4047
    .local v3, "end":I
    invoke-virtual {v2, p2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4048
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/ObjectProperty;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4049
    sub-int v4, v3, p1

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLength(I)V

    .line 4050
    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private mulExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2719
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2721
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2722
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2730
    goto :goto_1

    .line 2726
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2727
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2728
    goto :goto_0

    .line 2732
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private mustHaveXML()V
    .locals 1

    .line 476
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 477
    const-string v0, "msg.XML.not.available"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 479
    :cond_0
    return-void
.end method

.method private mustMatchToken(ILjava/lang/String;IIZ)Z
    .locals 1
    .param p1, "toMatch"    # I
    .param p2, "msgId"    # Ljava/lang/String;
    .param p3, "pos"    # I
    .param p4, "len"    # I
    .param p5, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 468
    invoke-direct {p0, p1, p5}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 469
    const/4 v0, 0x1

    return v0

    .line 471
    :cond_0
    invoke-virtual {p0, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 472
    const/4 v0, 0x0

    return v0
.end method

.method private mustMatchToken(ILjava/lang/String;Z)Z
    .locals 7
    .param p1, "toMatch"    # I
    .param p2, "messageId"    # Ljava/lang/String;
    .param p3, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v5, v0, v1

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v6, p3

    .end local p1    # "toMatch":I
    .end local p2    # "messageId":Ljava/lang/String;
    .end local p3    # "ignoreComment":Z
    .local v2, "toMatch":I
    .local v3, "messageId":Ljava/lang/String;
    .local v6, "ignoreComment":Z
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;IIZ)Z

    move-result p1

    return p1
.end method

.method private name(II)Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .param p1, "ttFlagged"    # I
    .param p2, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3490
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v0

    .line 3491
    .local v0, "nameString":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "namePos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .local v2, "nameLineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3492
    .local v3, "nameColumn":I
    const/high16 v4, 0x20000

    and-int/2addr v4, p1

    if-eqz v4, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    const/16 v5, 0x74

    if-ne v4, v5, :cond_0

    .line 3495
    new-instance v4, Lorg/mozilla/javascript/ast/Label;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v5, v1

    invoke-direct {v4, v1, v5}, Lorg/mozilla/javascript/ast/Label;-><init>(II)V

    .line 3496
    .local v4, "label":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/ast/Label;->setName(Ljava/lang/String;)V

    .line 3497
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v5

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/javascript/ast/Label;->setLineColumnNumber(II)V

    .line 3498
    return-object v4

    .line 3503
    .end local v4    # "label":Lorg/mozilla/javascript/ast/Label;
    :cond_0
    invoke-direct {p0, v1, v0, v2, v3}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3505
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3506
    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    return-object v4

    .line 3508
    :cond_1
    const/4 v4, 0x1

    const/16 v5, 0x2c

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    return-object v4
.end method

.method private nameOrLabel()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2223
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x2c

    if-ne v0, v1, :cond_7

    .line 2224
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2227
    .local v0, "pos":I
    iget v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2228
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2230
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x90

    if-eq v5, v6, :cond_0

    .line 2231
    new-instance v1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v4, v2}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2232
    .local v1, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v2

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2233
    return-object v1

    .line 2236
    .end local v1    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    new-instance v5, Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-direct {v5, v0}, Lorg/mozilla/javascript/ast/LabeledStatement;-><init>(I)V

    .line 2237
    .local v5, "bundle":Lorg/mozilla/javascript/ast/LabeledStatement;
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Label;

    invoke-direct {p0, v7, v5}, Lorg/mozilla/javascript/Parser;->recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V

    .line 2238
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v7

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v8

    invoke-virtual {v5, v7, v8}, Lorg/mozilla/javascript/ast/LabeledStatement;->setLineColumnNumber(II)V

    .line 2240
    const/4 v7, 0x0

    .line 2241
    .local v7, "stmt":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v8

    if-ne v8, v1, :cond_2

    .line 2242
    iget v8, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    or-int/2addr v8, v3

    iput v8, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2243
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2244
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v8

    if-eq v8, v6, :cond_1

    .line 2245
    new-instance v1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v4, v2}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v7, v1

    .line 2246
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2247
    goto :goto_1

    .line 2249
    :cond_1
    move-object v8, v4

    check-cast v8, Lorg/mozilla/javascript/ast/Label;

    invoke-direct {p0, v8, v5}, Lorg/mozilla/javascript/Parser;->recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V

    goto :goto_0

    .line 2254
    :cond_2
    :goto_1
    const/4 v1, 0x0

    :try_start_0
    iput-object v5, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2255
    if-nez v7, :cond_3

    .line 2256
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statementHelper()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    move-object v7, v2

    .line 2257
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    .line 2258
    .local v2, "ntt":I
    const/16 v3, 0xaf

    if-ne v2, v3, :cond_3

    .line 2259
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v3

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 2260
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v6

    if-ne v3, v6, :cond_3

    .line 2261
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2262
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2266
    .end local v2    # "ntt":I
    :cond_3
    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2268
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/Label;

    .line 2269
    .local v2, "lb":Lorg/mozilla/javascript/ast/Label;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2270
    .end local v2    # "lb":Lorg/mozilla/javascript/ast/Label;
    goto :goto_2

    .line 2271
    :cond_4
    nop

    .line 2275
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v1

    sub-int/2addr v1, v0

    goto :goto_3

    :cond_5
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v1

    :goto_3
    invoke-virtual {v5, v1}, Lorg/mozilla/javascript/ast/LabeledStatement;->setLength(I)V

    .line 2276
    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/LabeledStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2277
    return-object v5

    .line 2266
    :catchall_0
    move-exception v2

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2268
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/Label;

    .line 2269
    .local v3, "lb":Lorg/mozilla/javascript/ast/Label;
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2270
    .end local v3    # "lb":Lorg/mozilla/javascript/ast/Label;
    goto :goto_4

    .line 2271
    :cond_6
    throw v2

    .line 2223
    .end local v0    # "pos":I
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "bundle":Lorg/mozilla/javascript/ast/LabeledStatement;
    .end local v7    # "stmt":Lorg/mozilla/javascript/ast/AstNode;
    :cond_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private nextToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 429
    .local v0, "tt":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 430
    return v0
.end method

.method private static nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4233
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private static final nowAllSet(III)Z
    .locals 1
    .param p0, "before"    # I
    .param p1, "after"    # I
    .param p2, "mask"    # I

    .line 2072
    and-int v0, p0, p2

    if-eq v0, p2, :cond_0

    and-int v0, p1, p2

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private nullishCoalescingExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2578
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->orExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2579
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v1, 0x1

    const/16 v2, 0xb9

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2580
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2581
    .local v1, "opPos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nullishCoalescingExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2584
    .local v3, "rn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v4

    const/16 v5, 0x75

    if-eq v4, v5, :cond_0

    .line 2585
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v4

    const/16 v6, 0x76

    if-eq v4, v6, :cond_0

    .line 2586
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v4

    if-eq v4, v5, :cond_0

    .line 2587
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v4

    if-ne v4, v6, :cond_1

    .line 2588
    :cond_0
    const-string v4, "msg.nullish.bad.token"

    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2591
    :cond_1
    new-instance v4, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {v4, v2, v0, v3, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v4

    .line 2593
    .end local v1    # "opPos":I
    .end local v3    # "rn":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    return-object v0
.end method

.method private objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3763
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .local v2, "lineno":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3764
    .local v3, "column":I
    const/4 v4, -0x1

    .line 3765
    .local v4, "afterComma":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 3766
    .local v5, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ObjectProperty;>;"
    const/4 v6, 0x0

    .line 3767
    .local v6, "getterNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v7, 0x0

    .line 3768
    .local v7, "setterNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-boolean v8, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v8, :cond_0

    .line 3769
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    move-object v6, v8

    .line 3770
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    move-object v7, v8

    .line 3772
    :cond_0
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v8

    .line 3773
    .local v8, "objJsdocNode":Lorg/mozilla/javascript/ast/Comment;
    const/4 v9, 0x0

    .line 3776
    .local v9, "objectLiteralDestructuringDefault":Z
    :goto_0
    const/4 v10, 0x0

    .line 3777
    .local v10, "propertyName":Ljava/lang/String;
    const/4 v11, 0x1

    .line 3778
    .local v11, "entryKind":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v12

    .line 3779
    .local v12, "tt":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v13

    .line 3780
    .local v13, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    const/16 v14, 0xaf

    if-ne v12, v14, :cond_1

    .line 3781
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3782
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    move-result v12

    .line 3784
    :cond_1
    const/16 v14, 0x5f

    if-ne v12, v14, :cond_3

    .line 3785
    const/4 v15, -0x1

    if-eq v4, v15, :cond_2

    invoke-direct {v0, v1, v5, v4}, Lorg/mozilla/javascript/Parser;->warnTrailingComma(ILjava/util/List;I)V

    .line 3905
    .end local v10    # "propertyName":Ljava/lang/String;
    .end local v11    # "entryKind":I
    .end local v12    # "tt":I
    .end local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    :cond_2
    move/from16 v19, v2

    move/from16 v16, v4

    const/4 v4, 0x1

    goto/16 :goto_7

    .line 3788
    .restart local v10    # "propertyName":Ljava/lang/String;
    .restart local v11    # "entryKind":I
    .restart local v12    # "tt":I
    .restart local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    :cond_3
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v15

    .line 3789
    .local v15, "pname":Lorg/mozilla/javascript/ast/AstNode;
    const-string v14, "msg.bad.prop"

    if-nez v15, :cond_4

    .line 3790
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    move/from16 v19, v2

    move/from16 v16, v4

    goto/16 :goto_5

    .line 3792
    :cond_4
    move/from16 v16, v4

    .end local v4    # "afterComma":I
    .local v16, "afterComma":I
    iget-object v4, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v4

    .line 3793
    .end local v10    # "propertyName":Ljava/lang/String;
    .local v4, "propertyName":Ljava/lang/String;
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3794
    .local v10, "ppos":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3795
    move/from16 v17, v9

    .end local v9    # "objectLiteralDestructuringDefault":Z
    .local v17, "objectLiteralDestructuringDefault":Z
    instance-of v9, v15, Lorg/mozilla/javascript/ast/Name;

    if-nez v9, :cond_7

    instance-of v9, v15, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v9, :cond_5

    move/from16 v19, v2

    move/from16 v18, v11

    goto :goto_1

    .line 3798
    :cond_5
    instance-of v9, v15, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    if-eqz v9, :cond_6

    .line 3800
    move-object v9, v15

    check-cast v9, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    .line 3801
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->getMethodName()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 3802
    move/from16 v18, v11

    .end local v11    # "entryKind":I
    .local v18, "entryKind":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v11

    move/from16 v19, v2

    .end local v2    # "lineno":I
    .local v19, "lineno":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    invoke-virtual {v9, v11, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    goto :goto_2

    .line 3798
    .end local v18    # "entryKind":I
    .end local v19    # "lineno":I
    .restart local v2    # "lineno":I
    .restart local v11    # "entryKind":I
    :cond_6
    move/from16 v19, v2

    move/from16 v18, v11

    .end local v2    # "lineno":I
    .end local v11    # "entryKind":I
    .restart local v18    # "entryKind":I
    .restart local v19    # "lineno":I
    goto :goto_2

    .line 3795
    .end local v18    # "entryKind":I
    .end local v19    # "lineno":I
    .restart local v2    # "lineno":I
    .restart local v11    # "entryKind":I
    :cond_7
    move/from16 v19, v2

    move/from16 v18, v11

    .line 3797
    .end local v2    # "lineno":I
    .end local v11    # "entryKind":I
    .restart local v18    # "entryKind":I
    .restart local v19    # "lineno":I
    :goto_1
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v9

    invoke-virtual {v15, v2, v9}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 3813
    :goto_2
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    .line 3814
    .local v2, "peeked":I
    const/16 v9, 0x62

    if-eq v2, v9, :cond_12

    const/16 v9, 0x74

    if-eq v2, v9, :cond_12

    const/16 v9, 0x5f

    if-eq v2, v9, :cond_12

    .line 3815
    const/16 v9, 0x63

    if-ne v2, v9, :cond_a

    .line 3817
    const/4 v9, 0x1

    .line 3818
    .end local v17    # "objectLiteralDestructuringDefault":Z
    .restart local v9    # "objectLiteralDestructuringDefault":Z
    iget-object v11, v0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v11}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v11

    move/from16 v17, v9

    .end local v9    # "objectLiteralDestructuringDefault":Z
    .restart local v17    # "objectLiteralDestructuringDefault":Z
    const/16 v9, 0xc8

    if-lt v11, v9, :cond_9

    .line 3819
    invoke-direct {v0, v15, v12}, Lorg/mozilla/javascript/Parser;->plainProperty(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3820
    const/16 v9, 0x62

    const/4 v11, 0x1

    invoke-direct {v0, v9, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 3821
    move/from16 v4, v16

    move/from16 v9, v17

    move/from16 v2, v19

    goto/16 :goto_0

    .line 3820
    :cond_8
    move/from16 v9, v17

    const/4 v4, 0x1

    goto/16 :goto_7

    .line 3826
    :cond_9
    const-string v9, "msg.default.args"

    invoke-virtual {v0, v9}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    move/from16 v9, v17

    move/from16 v11, v18

    goto :goto_3

    .line 3828
    :cond_a
    const/16 v9, 0x60

    if-ne v2, v9, :cond_b

    .line 3829
    const/16 v11, 0x8

    move/from16 v9, v17

    .end local v18    # "entryKind":I
    .restart local v11    # "entryKind":I
    goto :goto_3

    .line 3830
    .end local v11    # "entryKind":I
    .restart local v18    # "entryKind":I
    :cond_b
    invoke-virtual {v15}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v9

    const/16 v11, 0x2c

    if-ne v9, v11, :cond_d

    .line 3831
    const-string v9, "get"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 3832
    const/4 v11, 0x2

    move/from16 v9, v17

    .end local v18    # "entryKind":I
    .restart local v11    # "entryKind":I
    goto :goto_3

    .line 3833
    .end local v11    # "entryKind":I
    .restart local v18    # "entryKind":I
    :cond_c
    const-string/jumbo v9, "set"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 3834
    const/4 v11, 0x4

    move/from16 v9, v17

    .end local v18    # "entryKind":I
    .restart local v11    # "entryKind":I
    goto :goto_3

    .line 3837
    .end local v11    # "entryKind":I
    .restart local v18    # "entryKind":I
    :cond_d
    move/from16 v9, v17

    move/from16 v11, v18

    .end local v17    # "objectLiteralDestructuringDefault":Z
    .end local v18    # "entryKind":I
    .restart local v9    # "objectLiteralDestructuringDefault":Z
    .restart local v11    # "entryKind":I
    :goto_3
    move/from16 v20, v2

    .end local v2    # "peeked":I
    .local v20, "peeked":I
    const/4 v2, 0x2

    if-eq v11, v2, :cond_e

    const/4 v2, 0x4

    if-ne v11, v2, :cond_10

    .line 3838
    :cond_e
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v15

    .line 3839
    if-nez v15, :cond_f

    .line 3840
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3842
    :cond_f
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3844
    :cond_10
    if-nez v15, :cond_11

    .line 3845
    const/4 v2, 0x0

    .end local v4    # "propertyName":Ljava/lang/String;
    .local v2, "propertyName":Ljava/lang/String;
    goto :goto_4

    .line 3847
    .end local v2    # "propertyName":Ljava/lang/String;
    .restart local v4    # "propertyName":Ljava/lang/String;
    :cond_11
    iget-object v2, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    .line 3849
    .end local v4    # "propertyName":Ljava/lang/String;
    .restart local v2    # "propertyName":Ljava/lang/String;
    instance-of v4, v15, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    .line 3850
    invoke-direct {v0, v10, v15, v11, v4}, Lorg/mozilla/javascript/Parser;->methodDefinition(ILorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/ObjectProperty;

    move-result-object v4

    .line 3855
    .local v4, "objectProp":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-virtual {v15, v13}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3856
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3857
    .end local v4    # "objectProp":Lorg/mozilla/javascript/ast/ObjectProperty;
    goto :goto_4

    .line 3814
    .end local v9    # "objectLiteralDestructuringDefault":Z
    .end local v11    # "entryKind":I
    .end local v20    # "peeked":I
    .local v2, "peeked":I
    .local v4, "propertyName":Ljava/lang/String;
    .restart local v17    # "objectLiteralDestructuringDefault":Z
    .restart local v18    # "entryKind":I
    :cond_12
    move/from16 v20, v2

    .line 3859
    .end local v2    # "peeked":I
    .restart local v20    # "peeked":I
    invoke-virtual {v15, v13}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3860
    invoke-direct {v0, v15, v12}, Lorg/mozilla/javascript/Parser;->plainProperty(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v4

    move/from16 v9, v17

    move/from16 v11, v18

    .line 3862
    .end local v4    # "propertyName":Ljava/lang/String;
    .end local v17    # "objectLiteralDestructuringDefault":Z
    .end local v18    # "entryKind":I
    .local v2, "propertyName":Ljava/lang/String;
    .restart local v9    # "objectLiteralDestructuringDefault":Z
    .restart local v11    # "entryKind":I
    :goto_4
    instance-of v4, v15, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    if-eqz v4, :cond_13

    const/16 v4, 0x8

    if-eq v11, v4, :cond_13

    .line 3863
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3867
    .end local v10    # "ppos":I
    .end local v20    # "peeked":I
    :cond_13
    move-object v10, v2

    .end local v2    # "propertyName":Ljava/lang/String;
    .local v10, "propertyName":Ljava/lang/String;
    :goto_5
    iget-boolean v2, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v2, :cond_18

    if-eqz v10, :cond_18

    instance-of v2, v15, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    if-nez v2, :cond_18

    .line 3870
    const-string v2, "msg.dup.obj.lit.prop.strict"

    sparse-switch v11, :sswitch_data_0

    goto :goto_6

    .line 3887
    :sswitch_0
    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 3888
    invoke-virtual {v0, v2, v10}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3890
    :cond_14
    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 3881
    :sswitch_1
    invoke-interface {v6, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 3882
    invoke-virtual {v0, v2, v10}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3884
    :cond_15
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3885
    goto :goto_6

    .line 3873
    :sswitch_2
    invoke-interface {v6, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 3874
    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 3875
    :cond_16
    invoke-virtual {v0, v2, v10}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3877
    :cond_17
    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3878
    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3879
    nop

    .line 3896
    :cond_18
    :goto_6
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    .line 3898
    const/16 v2, 0x62

    const/4 v4, 0x1

    invoke-direct {v0, v2, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 3899
    iget-object v2, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3903
    .end local v10    # "propertyName":Ljava/lang/String;
    .end local v11    # "entryKind":I
    .end local v12    # "tt":I
    .end local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v15    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    .end local v16    # "afterComma":I
    .local v4, "afterComma":I
    move/from16 v2, v19

    goto/16 :goto_0

    .line 3905
    .end local v4    # "afterComma":I
    .restart local v16    # "afterComma":I
    :cond_19
    :goto_7
    const-string v2, "msg.no.brace.prop"

    const/16 v10, 0x5f

    invoke-direct {v0, v10, v2, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3906
    new-instance v2, Lorg/mozilla/javascript/ast/ObjectLiteral;

    iget-object v4, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, v1

    invoke-direct {v2, v1, v4}, Lorg/mozilla/javascript/ast/ObjectLiteral;-><init>(II)V

    .line 3907
    .local v2, "pn":Lorg/mozilla/javascript/ast/ObjectLiteral;
    if-eqz v9, :cond_1a

    .line 3908
    const/16 v4, 0x1d

    const/4 v11, 0x1

    invoke-virtual {v2, v4, v11}, Lorg/mozilla/javascript/ast/ObjectLiteral;->putIntProp(II)V

    .line 3910
    :cond_1a
    if-eqz v8, :cond_1b

    .line 3911
    invoke-virtual {v2, v8}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3913
    :cond_1b
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setElements(Ljava/util/List;)V

    .line 3914
    move/from16 v4, v19

    .end local v19    # "lineno":I
    .local v4, "lineno":I
    invoke-virtual {v2, v4, v3}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setLineColumnNumber(II)V

    .line 3915
    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x4 -> :sswitch_0
        0x8 -> :sswitch_2
    .end sparse-switch
.end method

.method private objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3920
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 3921
    .local v0, "tt":I
    const/16 v1, 0xc8

    const/4 v2, 0x0

    const-string v3, "msg.bad.prop"

    sparse-switch v0, :sswitch_data_0

    .line 3973
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 3975
    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3976
    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v3

    iget-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 3974
    invoke-static {v1, v3, v4}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3979
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    .line 3980
    .local v3, "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_0

    .line 3936
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_0
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v4

    if-lt v4, v1, :cond_1

    .line 3937
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3938
    .local v1, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    .line 3939
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 3940
    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    .line 3941
    .local v4, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 3942
    .local v5, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    const/16 v7, 0x5d

    if-eq v6, v7, :cond_0

    .line 3943
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3945
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    .line 3947
    new-instance v3, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v6, v1

    invoke-direct {v3, v1, v6}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;-><init>(II)V

    .line 3948
    .restart local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v2, v4}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 3949
    move-object v6, v3

    check-cast v6, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3950
    .end local v1    # "pos":I
    .end local v2    # "lineno":I
    .end local v4    # "column":I
    .end local v5    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3951
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3952
    return-object v2

    .line 3927
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;

    move-result-object v3

    .line 3928
    .restart local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3932
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 3933
    .restart local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3923
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    .line 3924
    .restart local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3957
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_4
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v4

    if-lt v4, v1, :cond_2

    .line 3958
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3959
    .restart local v1    # "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    .line 3960
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 3961
    .restart local v2    # "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3962
    .local v3, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3964
    .local v4, "pname":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v5, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v6, v1

    invoke-direct {v5, v1, v6, v4}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 3965
    .end local v4    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    .local v5, "pname":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v5, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 3966
    .end local v1    # "pos":I
    .end local v2    # "lineno":I
    .end local v3    # "column":I
    move-object v3, v5

    goto :goto_0

    .line 3967
    .end local v5    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3968
    return-object v2

    .line 3985
    .local v3, "pname":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    return-object v3

    .line 3982
    .end local v3    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :cond_3
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_4
        0x2c -> :sswitch_3
        0x2d -> :sswitch_2
        0x2e -> :sswitch_1
        0x59 -> :sswitch_2
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private orExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2597
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->andExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2598
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v1, 0x1

    const/16 v2, 0x75

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2599
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2600
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->orExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2602
    .end local v1    # "opPos":I
    :cond_0
    return-object v0
.end method

.method private parenExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3449
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3450
    .local v0, "wasInForInit":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3452
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 3453
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v3

    .local v3, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    .line 3454
    .local v4, "column":I
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3455
    .local v5, "begin":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    const/16 v7, 0x61

    const/4 v8, 0x1

    if-ne v6, v7, :cond_0

    new-instance v6, Lorg/mozilla/javascript/ast/EmptyExpression;

    invoke-direct {v6, v5}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 3456
    .local v6, "e":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v9

    const/16 v10, 0x84

    if-ne v9, v10, :cond_1

    .line 3457
    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3485
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3457
    return-object v1

    .line 3459
    :cond_1
    :try_start_1
    const-string v9, "msg.no.paren"

    invoke-direct {p0, v7, v9, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3461
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v7, v5

    .line 3463
    .local v7, "length":I
    nop

    .line 3464
    const/16 v9, 0x1d

    invoke-virtual {v6, v9, v1}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v9

    if-ne v9, v8, :cond_2

    move v9, v8

    goto :goto_1

    :cond_2
    move v9, v1

    .line 3465
    .local v9, "hasObjectLiteralDestructuring":Z
    :goto_1
    const/16 v10, 0x1c

    invoke-virtual {v6, v10, v1}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v11

    if-ne v11, v8, :cond_3

    move v1, v8

    .line 3466
    .local v1, "hasTrailingComma":Z
    :cond_3
    if-nez v1, :cond_4

    if-nez v9, :cond_4

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v11

    const/16 v12, 0x8d

    if-ne v11, v12, :cond_5

    .line 3467
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v11

    const/16 v12, 0xb2

    if-eq v11, v12, :cond_5

    .line 3468
    const-string v8, "msg.syntax"

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3469
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3485
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3469
    return-object v8

    .line 3472
    :cond_5
    :try_start_2
    new-instance v11, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-direct {v11, v5, v7, v6}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 3473
    .local v11, "pn":Lorg/mozilla/javascript/ast/ParenthesizedExpression;
    invoke-virtual {v11, v3, v4}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->setLineColumnNumber(II)V

    .line 3474
    if-nez v2, :cond_6

    .line 3475
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v12

    move-object v2, v12

    .line 3477
    :cond_6
    if-eqz v2, :cond_7

    .line 3478
    invoke-virtual {v11, v2}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3480
    :cond_7
    if-eqz v1, :cond_8

    .line 3481
    invoke-virtual {v11, v10, v8}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->putIntProp(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 3483
    :cond_8
    nop

    .line 3485
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3483
    return-object v11

    .line 3485
    .end local v1    # "hasTrailingComma":Z
    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v3    # "lineno":I
    .end local v4    # "column":I
    .end local v5    # "begin":I
    .end local v6    # "e":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "length":I
    .end local v9    # "hasObjectLiteralDestructuring":Z
    .end local v11    # "pn":Lorg/mozilla/javascript/ast/ParenthesizedExpression;
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3486
    throw v1
.end method

.method private parse()Lorg/mozilla/javascript/ast/AstRoot;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 596
    const/4 v0, 0x0

    .line 597
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/AstRoot;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/AstRoot;-><init>(I)V

    .line 598
    .local v1, "root":Lorg/mozilla/javascript/ast/AstRoot;
    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 600
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 601
    .local v2, "baseLineno":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v3

    iput v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 602
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v3

    iput v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenColumn:I

    .line 603
    move v3, v0

    .line 605
    .local v3, "end":I
    const/4 v4, 0x1

    .line 606
    .local v4, "inDirectivePrologue":Z
    iget-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 608
    .local v5, "savedStrictMode":Z
    iget-boolean v6, p0, Lorg/mozilla/javascript/Parser;->defaultUseStrictDirective:Z

    iput-boolean v6, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 609
    iget-boolean v6, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_0

    .line 610
    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/ast/AstRoot;->setInStrictMode(Z)V

    .line 615
    :cond_0
    :goto_0
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    .line 616
    .local v6, "tt":I
    if-gtz v6, :cond_1

    .line 617
    goto :goto_2

    .line 621
    :cond_1
    const/16 v8, 0x7a

    if-ne v6, v8, :cond_3

    .line 622
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catch Ljava/lang/StackOverflowError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 624
    nop

    .line 626
    :try_start_1
    iget-boolean v8, p0, Lorg/mozilla/javascript/Parser;->calledByCompileFunction:Z

    if-eqz v8, :cond_2

    .line 627
    const/4 v8, 0x2

    goto :goto_1

    .line 628
    :cond_2
    move v8, v7

    .line 625
    :goto_1
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v8
    :try_end_1
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/StackOverflowError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 631
    .local v8, "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_3

    .line 629
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :catch_0
    move-exception v8

    .line 630
    .local v8, "e":Lorg/mozilla/javascript/Parser$ParserException;
    nop

    .line 656
    .end local v6    # "tt":I
    .end local v8    # "e":Lorg/mozilla/javascript/Parser$ParserException;
    :goto_2
    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 657
    goto :goto_4

    .line 632
    .restart local v6    # "tt":I
    :cond_3
    const/16 v8, 0xaf

    if-ne v6, v8, :cond_4

    .line 633
    :try_start_2
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    .line 634
    .local v8, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    goto :goto_3

    .line 636
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    .line 637
    .restart local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v4, :cond_6

    .line 638
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;

    move-result-object v9

    .line 639
    .local v9, "directive":Ljava/lang/String;
    if-nez v9, :cond_5

    .line 640
    const/4 v4, 0x0

    goto :goto_3

    .line 641
    :cond_5
    const-string/jumbo v10, "use strict"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 642
    iput-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 643
    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/ast/AstRoot;->setInStrictMode(Z)V

    .line 647
    .end local v9    # "directive":Ljava/lang/String;
    :cond_6
    :goto_3
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    move v3, v9

    .line 648
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/ast/AstRoot;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 649
    invoke-virtual {v8, v1}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_2
    .catch Ljava/lang/StackOverflowError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 650
    .end local v6    # "tt":I
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 656
    :catchall_0
    move-exception v6

    goto :goto_6

    .line 651
    :catch_1
    move-exception v6

    .line 652
    .local v6, "ex":Ljava/lang/StackOverflowError;
    :try_start_3
    const-string v8, "msg.too.deep.parser.recursion"

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 653
    .local v8, "msg":Ljava/lang/String;
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v9}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v9, :cond_8

    .end local v6    # "ex":Ljava/lang/StackOverflowError;
    .end local v8    # "msg":Ljava/lang/String;
    goto :goto_2

    .line 659
    :goto_4
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportErrorsIfExists(I)V

    .line 662
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    if-eqz v6, :cond_7

    .line 665
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v7

    .line 666
    .local v6, "last":I
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/AstNode;

    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 667
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/Comment;

    .line 668
    .local v8, "c":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/ast/AstRoot;->addComment(Lorg/mozilla/javascript/ast/Comment;)V

    .line 669
    .end local v8    # "c":Lorg/mozilla/javascript/ast/Comment;
    goto :goto_5

    .line 672
    .end local v6    # "last":I
    :cond_7
    sub-int v6, v3, v0

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/AstRoot;->setLength(I)V

    .line 673
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/AstRoot;->setSourceName(Ljava/lang/String;)V

    .line 674
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstRoot;->setBaseLineno(I)V

    .line 675
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v6

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/AstRoot;->setEndLineno(I)V

    .line 676
    return-object v1

    .line 654
    .local v6, "ex":Ljava/lang/StackOverflowError;
    .local v8, "msg":Ljava/lang/String;
    :cond_8
    :try_start_4
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v8, v7, v9, v10, v11}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v7

    .end local v0    # "pos":I
    .end local v1    # "root":Lorg/mozilla/javascript/ast/AstRoot;
    .end local v2    # "baseLineno":I
    .end local v3    # "end":I
    .end local v4    # "inDirectivePrologue":Z
    .end local v5    # "savedStrictMode":Z
    throw v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 656
    .end local v6    # "ex":Ljava/lang/StackOverflowError;
    .end local v8    # "msg":Ljava/lang/String;
    .restart local v0    # "pos":I
    .restart local v1    # "root":Lorg/mozilla/javascript/ast/AstRoot;
    .restart local v2    # "baseLineno":I
    .restart local v3    # "end":I
    .restart local v4    # "inDirectivePrologue":Z
    .restart local v5    # "savedStrictMode":Z
    :goto_6
    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 657
    throw v6
.end method

.method private parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "type"    # I
    .param p2, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    const/4 v0, 0x0

    .line 681
    .local v0, "isExpressionClosure":Z
    const/16 v1, 0x5e

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    const/4 v3, 0x4

    if-nez v1, :cond_1

    .line 682
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v4, 0xb4

    if-ge v1, v4, :cond_0

    if-eq p1, v3, :cond_0

    .line 684
    const-string v1, "msg.no.brace.body"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 686
    :cond_0
    const/4 v0, 0x1

    .line 689
    :cond_1
    :goto_0
    const/4 v1, 0x0

    if-ne p1, v3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    move v3, v1

    .line 690
    .local v3, "isArrow":Z
    :goto_1
    iget v4, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/2addr v4, v2

    iput v4, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 691
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 692
    .local v4, "pos":I
    new-instance v5, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v5, v4}, Lorg/mozilla/javascript/ast/Block;-><init>(I)V

    .line 698
    .local v5, "pn":Lorg/mozilla/javascript/ast/Block;
    const/4 v6, 0x1

    .line 699
    .local v6, "inDirectivePrologue":Z
    iget-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 700
    .local v7, "savedStrictMode":Z
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 702
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v8

    invoke-virtual {v5, v1, v8}, Lorg/mozilla/javascript/ast/Block;->setLineColumnNumber(II)V

    .line 704
    if-eqz v0, :cond_4

    .line 705
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 706
    .local v1, "returnValue":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v8, Lorg/mozilla/javascript/ast/ReturnStatement;

    .line 708
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v9

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v10

    invoke-direct {v8, v9, v10, v1}, Lorg/mozilla/javascript/ast/ReturnStatement;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 710
    .local v8, "n":Lorg/mozilla/javascript/ast/ReturnStatement;
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v10, 0x19

    invoke-virtual {v8, v10, v9}, Lorg/mozilla/javascript/ast/ReturnStatement;->putProp(ILjava/lang/Object;)V

    .line 711
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v9

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v11

    invoke-virtual {v8, v9, v11}, Lorg/mozilla/javascript/ast/ReturnStatement;->setLineColumnNumber(II)V

    .line 712
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v10, v9}, Lorg/mozilla/javascript/ast/Block;->putProp(ILjava/lang/Object;)V

    .line 713
    if-eqz v3, :cond_3

    .line 714
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v10, 0x1a

    invoke-virtual {v8, v10, v9}, Lorg/mozilla/javascript/ast/ReturnStatement;->putProp(ILjava/lang/Object;)V

    .line 716
    :cond_3
    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/Block;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 717
    invoke-virtual {v8}, Lorg/mozilla/javascript/ast/ReturnStatement;->getLength()I

    move-result v9

    invoke-virtual {v5, v9}, Lorg/mozilla/javascript/ast/Block;->setLength(I)V

    .line 718
    .end local v1    # "returnValue":Lorg/mozilla/javascript/ast/AstNode;
    .end local v8    # "n":Lorg/mozilla/javascript/ast/ReturnStatement;
    goto/16 :goto_5

    .line 722
    :cond_4
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .line 723
    .local v1, "tt":I
    sparse-switch v1, :sswitch_data_0

    .line 737
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    goto :goto_3

    .line 729
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 730
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    .line 731
    .local v8, "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_4

    .line 733
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 734
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v8

    .line 735
    .restart local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_4

    .line 727
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    nop

    .line 757
    .end local v1    # "tt":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 758
    .local v1, "end":I
    const-string v8, "msg.no.brace.after.body"

    const/16 v9, 0x5f

    invoke-direct {p0, v9, v8, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_5

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    move v1, v8

    .line 759
    :cond_5
    sub-int v8, v1, v4

    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/Block;->setLength(I)V

    goto :goto_5

    .line 738
    .local v1, "tt":I
    .restart local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :goto_3
    if-eqz v6, :cond_8

    .line 739
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;

    move-result-object v9

    .line 740
    .local v9, "directive":Ljava/lang/String;
    if-nez v9, :cond_6

    .line 741
    const/4 v6, 0x0

    goto :goto_4

    .line 742
    :cond_6
    const-string/jumbo v10, "use strict"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 743
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/FunctionNode;->getDefaultParams()Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_7

    .line 744
    const-string v10, "msg.default.args.use.strict"

    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 746
    :cond_7
    iput-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 747
    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/ast/FunctionNode;->setInStrictMode(Z)V

    .line 748
    if-nez v7, :cond_8

    .line 749
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 755
    .end local v9    # "directive":Ljava/lang/String;
    :cond_8
    :goto_4
    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/Block;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 756
    .end local v1    # "tt":I
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 764
    :catchall_0
    move-exception v1

    iget v8, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v8, v2

    iput v8, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 765
    iput-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 766
    throw v1

    .line 761
    :catch_0
    move-exception v1

    .line 764
    :goto_5
    iget v1, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 765
    iput-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 766
    nop

    .line 768
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    .line 769
    return-object v5

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_2
        0x0 -> :sswitch_2
        0x5f -> :sswitch_2
        0x7a -> :sswitch_1
        0xaf -> :sswitch_0
    .end sparse-switch
.end method

.method private parseFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;)V
    .locals 16
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iput v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    .line 785
    const/16 v0, 0x61

    :try_start_0
    invoke-direct {v1, v0, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 786
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getPosition()I

    move-result v4

    sub-int/2addr v0, v4

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRp(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 931
    iget v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    sub-int/2addr v0, v3

    iput v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    .line 787
    return-void

    .line 791
    :cond_0
    const/4 v4, 0x0

    .line 792
    .local v4, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    const/4 v5, 0x0

    .line 794
    .local v5, "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    :try_start_1
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 796
    .local v6, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_0
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 797
    .local v7, "tt":I
    const/16 v8, 0x62

    const-string v9, "msg.parm.after.rest"

    if-ne v7, v0, :cond_2

    .line 798
    :try_start_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 800
    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v11, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v11, v11, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v12, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v11, v12

    invoke-virtual {v1, v9, v10, v11}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 803
    :cond_1
    const/16 v9, 0x1c

    invoke-virtual {v2, v9, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->putIntProp(II)V

    .line 804
    goto/16 :goto_5

    .line 806
    :cond_2
    const/16 v10, 0x5c

    const/16 v11, 0x60

    if-eq v7, v10, :cond_10

    const/16 v10, 0x5e

    if-ne v7, v10, :cond_3

    goto/16 :goto_2

    .line 852
    :cond_3
    const/4 v10, 0x0

    .line 853
    .local v10, "wasRest":Z
    const/4 v12, -0x1

    .local v12, "restStartLineno":I
    const/4 v13, -0x1

    .line 854
    .local v13, "restStartColumn":I
    const/16 v14, 0xb8

    if-ne v7, v14, :cond_5

    .line 855
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v14

    if-eqz v14, :cond_4

    .line 857
    iget-object v14, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v14, v14, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v15, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v15, v15, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v15, v0

    invoke-virtual {v1, v9, v14, v15}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 861
    :cond_4
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setHasRestParameter(Z)V

    .line 862
    const/4 v10, 0x1

    .line 863
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 864
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    move v12, v0

    .line 865
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v0

    move v13, v0

    .line 868
    :cond_5
    const-string v0, "msg.no.parm"

    const/16 v14, 0x2c

    invoke-direct {v1, v14, v0, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 869
    if-nez v10, :cond_6

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 871
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v14, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v14, v14, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v15, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v15, v15, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v14, v15

    invoke-virtual {v1, v9, v0, v14}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 875
    :cond_6
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    .line 876
    .local v0, "paramNameNode":Lorg/mozilla/javascript/ast/Name;
    if-eqz v10, :cond_7

    .line 877
    invoke-virtual {v0, v12, v13}, Lorg/mozilla/javascript/ast/Name;->setLineColumnNumber(II)V

    .line 879
    :cond_7
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v9

    .line 880
    .local v9, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v9, :cond_8

    .line 881
    invoke-virtual {v0, v9}, Lorg/mozilla/javascript/ast/Name;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 883
    :cond_8
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 884
    iget-object v14, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v14}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v14

    .line 885
    .local v14, "paramName":Ljava/lang/String;
    invoke-virtual {v1, v11, v14}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 886
    iget-boolean v11, v1, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v11, :cond_c

    .line 887
    const-string v11, "eval"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    const-string v11, "arguments"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    .line 888
    :cond_9
    const-string v11, "msg.bad.id.strict"

    invoke-virtual {v1, v11, v14}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 890
    :cond_a
    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 891
    const-string v11, "msg.dup.param.strict"

    invoke-virtual {v1, v11, v14}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    :cond_b
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 895
    :cond_c
    const/16 v11, 0x63

    invoke-direct {v1, v11, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 896
    iget-object v11, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v11}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v11

    const/16 v15, 0xc8

    if-lt v11, v15, :cond_d

    .line 897
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    invoke-virtual {v2, v14, v11}, Lorg/mozilla/javascript/ast/FunctionNode;->putDefaultParams(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    .line 899
    :cond_d
    const-string v11, "msg.default.args"

    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 902
    .end local v0    # "paramNameNode":Lorg/mozilla/javascript/ast/Name;
    .end local v9    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .end local v14    # "paramName":Ljava/lang/String;
    :cond_e
    :goto_1
    goto :goto_4

    .line 903
    :cond_f
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_4

    .line 807
    .end local v10    # "wasRest":Z
    .end local v12    # "restStartLineno":I
    .end local v13    # "restStartColumn":I
    :cond_10
    :goto_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 809
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v12, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v10, v12

    invoke-virtual {v1, v9, v0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 812
    :cond_11
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->destructuringAssignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 813
    .local v0, "expr":Lorg/mozilla/javascript/ast/AstNode;
    if-nez v4, :cond_12

    .line 814
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    move-object v4, v9

    .line 817
    :cond_12
    instance-of v9, v0, Lorg/mozilla/javascript/ast/Assignment;

    const/4 v10, 0x0

    if-eqz v9, :cond_14

    .line 830
    move-object v9, v0

    check-cast v9, Lorg/mozilla/javascript/ast/Assignment;

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Assignment;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 831
    .local v9, "lhs":Lorg/mozilla/javascript/ast/AstNode;
    move-object v12, v0

    check-cast v12, Lorg/mozilla/javascript/ast/Assignment;

    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Assignment;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v12

    .line 832
    .local v12, "rhs":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v1, v9}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 833
    invoke-virtual {v2, v9}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 834
    iget-object v13, v1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v13}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v13

    .line 835
    .local v13, "pname":Ljava/lang/String;
    invoke-virtual {v1, v11, v13, v10}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 836
    if-nez v5, :cond_13

    .line 837
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    move-object v5, v10

    .line 839
    :cond_13
    invoke-interface {v4, v13, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 840
    invoke-interface {v5, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 841
    nop

    .end local v9    # "lhs":Lorg/mozilla/javascript/ast/AstNode;
    .end local v12    # "rhs":Lorg/mozilla/javascript/ast/AstNode;
    .end local v13    # "pname":Ljava/lang/String;
    goto :goto_3

    .line 842
    :cond_14
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 843
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 847
    iget-object v9, v1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v9

    .line 848
    .local v9, "pname":Ljava/lang/String;
    invoke-virtual {v1, v11, v9, v10}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 849
    invoke-interface {v4, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 851
    .end local v0    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v9    # "pname":Ljava/lang/String;
    :goto_3
    nop

    .line 906
    .end local v7    # "tt":I
    :goto_4
    invoke-direct {v1, v8, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-nez v0, :cond_19

    .line 908
    :goto_5
    if-eqz v4, :cond_17

    .line 909
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 911
    .local v0, "destructuringNode":Lorg/mozilla/javascript/Node;
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_16

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 912
    .local v8, "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    const/4 v9, 0x0

    .line 913
    .local v9, "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v5, :cond_15

    .line 914
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/ast/AstNode;

    move-object v9, v10

    .line 916
    :cond_15
    nop

    .line 919
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/Node;

    .line 920
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 917
    const/16 v12, 0x87

    invoke-virtual {v1, v12, v10, v11, v9}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 922
    .local v10, "assign":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 923
    .end local v8    # "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v9    # "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    .end local v10    # "assign":Lorg/mozilla/javascript/Node;
    goto :goto_6

    .line 924
    :cond_16
    const/16 v7, 0x17

    invoke-virtual {v2, v7, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->putProp(ILjava/lang/Object;)V

    .line 927
    .end local v0    # "destructuringNode":Lorg/mozilla/javascript/Node;
    :cond_17
    const-string v0, "msg.no.paren.after.parms"

    const/16 v7, 0x61

    invoke-direct {v1, v7, v0, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 928
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getPosition()I

    move-result v7

    sub-int/2addr v0, v7

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRp(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 931
    .end local v4    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v5    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v6    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_18
    iget v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    sub-int/2addr v0, v3

    iput v0, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    .line 932
    nop

    .line 933
    return-void

    .line 906
    .restart local v4    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .restart local v5    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .restart local v6    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_19
    const/16 v7, 0x61

    move v0, v7

    goto/16 :goto_0

    .line 931
    .end local v4    # "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v5    # "destructuringDefault":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v6    # "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    iget v4, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    sub-int/2addr v4, v3

    iput v4, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    .line 932
    throw v0
.end method

.method private peekFlaggedToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    .line 418
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    return v0
.end method

.method private peekToken()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    if-eqz v0, :cond_0

    .line 382
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    return v0

    .line 385
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v0

    .line 386
    .local v0, "tt":I
    const/4 v1, 0x0

    .line 389
    .local v1, "sawEOL":Z
    :goto_0
    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/16 v3, 0xaf

    if-ne v0, v3, :cond_3

    .line 390
    :cond_1
    if-ne v0, v2, :cond_2

    .line 391
    const/4 v1, 0x1

    .line 392
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v0

    goto :goto_0

    .line 394
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingComments()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 395
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getAndResetCurrentComment()Ljava/lang/String;

    move-result-object v2

    .line 396
    .local v2, "comment":Ljava/lang/String;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getTokenStartLineno()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v4

    invoke-direct {p0, v3, v4, v2}, Lorg/mozilla/javascript/Parser;->recordComment(IILjava/lang/String;)V

    .line 397
    nop

    .line 403
    .end local v2    # "comment":Ljava/lang/String;
    :cond_3
    iput v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    .line 404
    if-eqz v1, :cond_4

    const/high16 v2, 0x10000

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    or-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 405
    iget v2, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    return v2

    .line 399
    :cond_5
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v0

    goto :goto_0
.end method

.method private peekTokenOrEOL()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 454
    .local v0, "tt":I
    iget v1, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    const/high16 v2, 0x10000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 455
    const/4 v0, 0x1

    .line 457
    :cond_0
    return v0
.end method

.method private peekUntilNonComment(I)I
    .locals 1
    .param p1, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1612
    nop

    :goto_0
    const/16 v0, 0xaf

    if-ne p1, v0, :cond_0

    .line 1613
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1614
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result p1

    goto :goto_0

    .line 1616
    :cond_0
    return p1
.end method

.method private plainProperty(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;
    .locals 5
    .param p1, "property"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "ptt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3991
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 3992
    .local v0, "tt":I
    const/16 v1, 0x62

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    const/16 v1, 0x5f

    if-ne v0, v1, :cond_2

    :cond_0
    const/16 v1, 0x2c

    if-ne p2, v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3994
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v3, 0xb4

    if-lt v1, v3, :cond_2

    .line 3995
    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3996
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v3, 0xc8

    if-ge v1, v3, :cond_1

    .line 3997
    const-string v1, "msg.bad.object.init"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3999
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Lorg/mozilla/javascript/ast/Name;-><init>(ILjava/lang/String;)V

    .line 4000
    .local v1, "nn":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v3, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v3}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>()V

    .line 4001
    .local v3, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsShorthand(Z)V

    .line 4002
    invoke-virtual {v3, p1, v1}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeftAndRight(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4003
    return-object v3

    .line 4004
    .end local v1    # "nn":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    :cond_2
    const/16 v1, 0x63

    if-ne v0, v1, :cond_3

    .line 4006
    new-instance v2, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>()V

    .line 4007
    .local v2, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 4008
    new-instance v3, Lorg/mozilla/javascript/ast/Assignment;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Lorg/mozilla/javascript/ast/Assignment;-><init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4009
    .local v3, "defaultValue":Lorg/mozilla/javascript/ast/Assignment;
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/Assignment;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4010
    invoke-virtual {v2, p1, v3}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeftAndRight(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4011
    return-object v2

    .line 4013
    .end local v2    # "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v3    # "defaultValue":Lorg/mozilla/javascript/ast/Assignment;
    :cond_3
    const/16 v1, 0x74

    const-string v3, "msg.no.colon.prop"

    invoke-direct {p0, v1, v3, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 4014
    new-instance v1, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v1}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>()V

    .line 4015
    .local v1, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setOperatorPosition(I)V

    .line 4016
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeftAndRight(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4017
    return-object v1
.end method

.method private primaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3336
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekFlaggedToken()I

    move-result v0

    .line 3337
    .local v0, "ttFlagged":I
    const v1, 0xffff

    and-int/2addr v1, v0

    .line 3339
    .local v1, "tt":I
    const/4 v2, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 3439
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3440
    const-string v2, "msg.syntax"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 3420
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3421
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3353
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3354
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->let(ZI)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3361
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3362
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 3363
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->attributeAccess()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3424
    :sswitch_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3425
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "msg.reserved.id"

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3426
    goto/16 :goto_1

    .line 3341
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3342
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    return-object v2

    .line 3357
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3358
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parenExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3349
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3350
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    return-object v2

    .line 3345
    :sswitch_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3346
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->arrayLiteral()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3406
    :sswitch_8
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionParams()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    iget-boolean v2, p0, Lorg/mozilla/javascript/Parser;->insideMethod:Z

    if-nez v2, :cond_3

    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3407
    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isAllowSuper()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 3415
    :cond_2
    const-string v2, "msg.super.shorthand.function"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3417
    goto/16 :goto_1

    .line 3408
    :cond_3
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3409
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3410
    .local v2, "pos":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3411
    .local v3, "end":I
    new-instance v4, Lorg/mozilla/javascript/ast/KeywordLiteral;

    sub-int v5, v3, v2

    invoke-direct {v4, v2, v5, v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    .line 3412
    .local v4, "keywordLiteral":Lorg/mozilla/javascript/ast/KeywordLiteral;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v5

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/javascript/ast/KeywordLiteral;->setLineColumnNumber(II)V

    .line 3413
    return-object v4

    .line 3397
    .end local v2    # "pos":I
    .end local v3    # "end":I
    .end local v4    # "keywordLiteral":Lorg/mozilla/javascript/ast/KeywordLiteral;
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3398
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3399
    .restart local v2    # "pos":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3400
    .restart local v3    # "end":I
    new-instance v4, Lorg/mozilla/javascript/ast/KeywordLiteral;

    sub-int v5, v3, v2

    invoke-direct {v4, v2, v5, v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    .line 3401
    .restart local v4    # "keywordLiteral":Lorg/mozilla/javascript/ast/KeywordLiteral;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v5

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/javascript/ast/KeywordLiteral;->setLineColumnNumber(II)V

    .line 3402
    return-object v4

    .line 3377
    .end local v2    # "pos":I
    .end local v3    # "end":I
    .end local v4    # "keywordLiteral":Lorg/mozilla/javascript/ast/KeywordLiteral;
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3378
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;

    move-result-object v2

    return-object v2

    .line 3372
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3373
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3366
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3367
    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->name(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3382
    :sswitch_d
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3384
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/TokenStream;->readRegExp(I)V

    .line 3385
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .restart local v2    # "pos":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3386
    .restart local v3    # "end":I
    new-instance v4, Lorg/mozilla/javascript/ast/RegExpLiteral;

    sub-int v5, v3, v2

    invoke-direct {v4, v2, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;-><init>(II)V

    .line 3387
    .local v4, "re":Lorg/mozilla/javascript/ast/RegExpLiteral;
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;->setValue(Ljava/lang/String;)V

    .line 3388
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->readAndClearRegExpFlags()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;->setFlags(Ljava/lang/String;)V

    .line 3389
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v5

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/javascript/ast/RegExpLiteral;->setLineColumnNumber(II)V

    .line 3390
    return-object v4

    .line 3434
    .end local v2    # "pos":I
    .end local v3    # "end":I
    .end local v4    # "re":Lorg/mozilla/javascript/ast/RegExpLiteral;
    :sswitch_e
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3435
    const-string v2, "msg.unexpected.eof"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3436
    goto :goto_1

    .line 3429
    :sswitch_f
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3431
    nop

    .line 3444
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3445
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_f
        0x0 -> :sswitch_e
        0x18 -> :sswitch_d
        0x2c -> :sswitch_c
        0x2d -> :sswitch_b
        0x2e -> :sswitch_a
        0x2f -> :sswitch_9
        0x30 -> :sswitch_9
        0x31 -> :sswitch_9
        0x32 -> :sswitch_9
        0x4f -> :sswitch_8
        0x59 -> :sswitch_b
        0x5c -> :sswitch_7
        0x5e -> :sswitch_6
        0x60 -> :sswitch_5
        0x6f -> :sswitch_d
        0x7a -> :sswitch_4
        0x8c -> :sswitch_3
        0xa1 -> :sswitch_2
        0xa7 -> :sswitch_1
        0xb4 -> :sswitch_0
    .end sparse-switch
.end method

.method private processDestructuringDefaults(ILorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/Node;ILorg/mozilla/javascript/Parser$Transformer;)V
    .locals 12
    .param p1, "variableType"    # I
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p4, "n"    # Lorg/mozilla/javascript/ast/Assignment;
    .param p5, "rightElem"    # Lorg/mozilla/javascript/Node;
    .param p6, "setOp"    # I
    .param p7, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/javascript/ast/Assignment;",
            "Lorg/mozilla/javascript/Node;",
            "I",
            "Lorg/mozilla/javascript/Parser$Transformer;",
            ")V"
        }
    .end annotation

    .line 4506
    .local p3, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p5

    move-object/from16 v1, p7

    invoke-virtual/range {p4 .. p4}, Lorg/mozilla/javascript/ast/Assignment;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 4507
    .local v2, "left":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x0

    .line 4508
    .local v3, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    const/16 v5, 0x2c

    if-ne v4, v5, :cond_2

    .line 4509
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v4

    .line 4516
    .local v4, "name":Ljava/lang/String;
    invoke-virtual/range {p4 .. p4}, Lorg/mozilla/javascript/ast/Assignment;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    if-eqz v1, :cond_0

    invoke-interface {v1, v5}, Lorg/mozilla/javascript/Parser$Transformer;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    :cond_0
    move-object v3, v5

    .line 4518
    new-instance v5, Lorg/mozilla/javascript/Node;

    new-instance v6, Lorg/mozilla/javascript/Node;

    .line 4521
    const-string/jumbo v7, "undefined"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    const/16 v9, 0x33

    invoke-direct {v6, v9, v8, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    const/16 v8, 0x73

    invoke-direct {v5, v8, v6, v3, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4525
    .local v5, "cond_inner":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/Node;

    new-instance v10, Lorg/mozilla/javascript/Node;

    .line 4528
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    invoke-direct {v10, v9, v7, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-direct {v6, v8, v10, v5, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4533
    .local v6, "cond":Lorg/mozilla/javascript/Node;
    if-nez v1, :cond_1

    .line 4534
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v7, v5, v3}, Lorg/mozilla/javascript/ast/ScriptNode;->putDestructuringRvalues(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4537
    :cond_1
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v8, 0x36

    const/4 v9, 0x0

    invoke-virtual {p0, v8, v4, v9}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    move/from16 v9, p6

    invoke-direct {v7, v9, v8, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-virtual {p2, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4538
    const/4 v7, -0x1

    if-eq p1, v7, :cond_3

    .line 4539
    const/4 v7, 0x1

    invoke-virtual {p0, p1, v4, v7}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 4540
    invoke-interface {p3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4508
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "cond_inner":Lorg/mozilla/javascript/Node;
    .end local v6    # "cond":Lorg/mozilla/javascript/Node;
    :cond_2
    move/from16 v9, p6

    .line 4545
    :cond_3
    :goto_0
    return-void
.end method

.method private propertyAccess(ILorg/mozilla/javascript/ast/AstNode;Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "tt"    # I
    .param p2, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p3, "isOptionalChain"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3076
    if-nez p2, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3077
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x4f

    if-ne v0, v1, :cond_1

    if-eqz p3, :cond_1

    .line 3078
    const-string v0, "msg.optional.super"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3079
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    return-object v0

    .line 3082
    :cond_1
    const/4 v0, 0x0

    .line 3083
    .local v0, "memberTypeFlags":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .line 3084
    .local v1, "lineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3085
    .local v2, "dotPos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3086
    .local v3, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3088
    const/16 v4, 0x9d

    if-ne p1, v4, :cond_2

    .line 3089
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 3090
    const/4 v0, 0x4

    .line 3093
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v4

    const-string v5, "msg.no.name.after.dot"

    if-nez v4, :cond_5

    .line 3094
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v4

    .line 3095
    .local v4, "maybeName":I
    const/16 v6, 0x2c

    if-eq v4, v6, :cond_4

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3096
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 3098
    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3099
    invoke-virtual {v7}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v7

    iget-boolean v8, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 3097
    invoke-static {v6, v7, v8}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v6

    if-nez v6, :cond_4

    .line 3101
    :cond_3
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3104
    :cond_4
    const/4 v5, 0x1

    const/16 v6, 0x21

    invoke-direct {p0, v5, v6}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v5

    .line 3105
    .local v5, "name":Lorg/mozilla/javascript/ast/Name;
    new-instance v6, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v6, p2, v5, v2}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/Name;I)V

    .line 3106
    .local v6, "pg":Lorg/mozilla/javascript/ast/PropertyGet;
    invoke-virtual {v6, v1, v3}, Lorg/mozilla/javascript/ast/PropertyGet;->setLineColumnNumber(II)V

    .line 3107
    return-object v6

    .line 3110
    .end local v4    # "maybeName":I
    .end local v5    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v6    # "pg":Lorg/mozilla/javascript/ast/PropertyGet;
    :cond_5
    const/4 v4, 0x0

    .line 3111
    .local v4, "ref":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v6

    .line 3112
    .local v6, "token":I
    const/16 v7, 0xba

    const/4 v8, -0x1

    sparse-switch v6, :sswitch_data_0

    .line 3166
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v9}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 3168
    invoke-static {v6}, Lorg/mozilla/javascript/Token;->keywordToName(I)Ljava/lang/String;

    move-result-object v9

    .line 3169
    .local v9, "name":Ljava/lang/String;
    if-eqz v9, :cond_b

    .line 3170
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v10

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v11

    invoke-direct {p0, v5, v9, v10, v11}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3171
    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3172
    goto/16 :goto_0

    .line 3133
    .end local v9    # "name":Ljava/lang/String;
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->attributeAccess()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3134
    goto/16 :goto_0

    .line 3138
    :sswitch_1
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    .line 3139
    .local v5, "name":Ljava/lang/String;
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v10

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v11

    invoke-direct {p0, v9, v5, v10, v11}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3140
    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3141
    goto :goto_0

    .line 3157
    .end local v5    # "name":Ljava/lang/String;
    :sswitch_2
    if-ne p1, v7, :cond_6

    .line 3159
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v5

    invoke-direct {p0, p2, v5, p3}, Lorg/mozilla/javascript/Parser;->makeFunctionCall(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/FunctionCall;

    move-result-object v5

    return-object v5

    .line 3161
    :cond_6
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3162
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v5

    return-object v5

    .line 3145
    :sswitch_3
    if-ne p1, v7, :cond_7

    .line 3147
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3148
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, p2, v5}, Lorg/mozilla/javascript/Parser;->makeElemGet(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ElementGet;

    move-result-object v5

    .line 3149
    .local v5, "g":Lorg/mozilla/javascript/ast/ElementGet;
    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/ElementGet;->setType(I)Lorg/mozilla/javascript/Node;

    .line 3150
    return-object v5

    .line 3152
    .end local v5    # "g":Lorg/mozilla/javascript/ast/ElementGet;
    :cond_7
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3153
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v5

    return-object v5

    .line 3115
    :sswitch_4
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v9

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v10

    const-string/jumbo v11, "throw"

    invoke-direct {p0, v5, v11, v9, v10}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3116
    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3117
    goto :goto_0

    .line 3121
    :sswitch_5
    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3122
    goto :goto_0

    .line 3126
    :sswitch_6
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v9

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v10

    const-string v11, "*"

    invoke-direct {p0, v5, v11, v9, v10}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3127
    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 3128
    nop

    .line 3179
    :goto_0
    instance-of v5, v4, Lorg/mozilla/javascript/ast/XmlRef;

    .line 3180
    .local v5, "xml":Z
    if-eqz v5, :cond_8

    new-instance v8, Lorg/mozilla/javascript/ast/XmlMemberGet;

    invoke-direct {v8}, Lorg/mozilla/javascript/ast/XmlMemberGet;-><init>()V

    goto :goto_1

    :cond_8
    new-instance v8, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v8}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>()V

    .line 3181
    .local v8, "result":Lorg/mozilla/javascript/ast/InfixExpression;
    :goto_1
    if-eqz v5, :cond_9

    const/16 v9, 0x79

    if-ne p1, v9, :cond_9

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/ast/InfixExpression;->setType(I)Lorg/mozilla/javascript/Node;

    .line 3182
    :cond_9
    if-eqz p3, :cond_a

    .line 3183
    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/ast/InfixExpression;->setType(I)Lorg/mozilla/javascript/Node;

    .line 3185
    :cond_a
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v7

    .line 3186
    .local v7, "pos":I
    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/ast/InfixExpression;->setPosition(I)V

    .line 3187
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/ast/InfixExpression;->setLength(I)V

    .line 3188
    sub-int v9, v2, v7

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/ast/InfixExpression;->setOperatorPosition(I)V

    .line 3189
    invoke-virtual {v8, v1, v3}, Lorg/mozilla/javascript/ast/InfixExpression;->setLineColumnNumber(II)V

    .line 3190
    invoke-virtual {v8, p2}, Lorg/mozilla/javascript/ast/InfixExpression;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3191
    invoke-virtual {v8, v4}, Lorg/mozilla/javascript/ast/InfixExpression;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3192
    return-object v8

    .line 3175
    .end local v5    # "xml":Z
    .end local v7    # "pos":I
    .end local v8    # "result":Lorg/mozilla/javascript/ast/InfixExpression;
    :cond_b
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3176
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v5

    return-object v5

    nop

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_6
        0x2c -> :sswitch_5
        0x37 -> :sswitch_4
        0x5c -> :sswitch_3
        0x60 -> :sswitch_2
        0x8c -> :sswitch_1
        0xa1 -> :sswitch_0
    .end sparse-switch
.end method

.method private propertyName(II)Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .param p1, "atPos"    # I
    .param p2, "memberTypeFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3252
    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    move v1, p1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .local v2, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 3253
    .local v3, "column":I
    const/4 v4, -0x1

    .line 3254
    .local v4, "colonPos":I
    iget v5, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/4 v6, 0x1

    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v5

    .line 3255
    .local v5, "name":Lorg/mozilla/javascript/ast/Name;
    const/4 v7, 0x0

    .line 3257
    .local v7, "ns":Lorg/mozilla/javascript/ast/Name;
    const/16 v8, 0x9e

    invoke-direct {p0, v8, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 3258
    move-object v7, v5

    .line 3259
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3261
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    .line 3278
    const-string v0, "msg.no.name.after.coloncolon"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3279
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    return-object v0

    .line 3275
    :sswitch_0
    invoke-direct {p0, p1, v7, v4}, Lorg/mozilla/javascript/Parser;->xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;

    move-result-object v0

    return-object v0

    .line 3264
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v5

    .line 3265
    goto :goto_1

    .line 3269
    :sswitch_2
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v8

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v9

    const-string v10, "*"

    invoke-direct {p0, v6, v10, v8, v9}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;II)V

    .line 3270
    const/4 v6, 0x0

    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v5

    .line 3271
    nop

    .line 3283
    :cond_1
    :goto_1
    if-nez v7, :cond_2

    if-nez p2, :cond_2

    if-ne p1, v0, :cond_2

    .line 3284
    return-object v5

    .line 3287
    :cond_2
    new-instance v0, Lorg/mozilla/javascript/ast/XmlPropRef;

    invoke-static {v5}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v6

    sub-int/2addr v6, v1

    invoke-direct {v0, v1, v6}, Lorg/mozilla/javascript/ast/XmlPropRef;-><init>(II)V

    .line 3288
    .local v0, "ref":Lorg/mozilla/javascript/ast/XmlPropRef;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/XmlPropRef;->setAtPos(I)V

    .line 3289
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/ast/XmlPropRef;->setNamespace(Lorg/mozilla/javascript/ast/Name;)V

    .line 3290
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/XmlPropRef;->setColonPos(I)V

    .line 3291
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/XmlPropRef;->setPropName(Lorg/mozilla/javascript/ast/Name;)V

    .line 3292
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/ast/XmlPropRef;->setLineColumnNumber(II)V

    .line 3293
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_2
        0x2c -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private recordComment(IILjava/lang/String;)V
    .locals 5
    .param p1, "lineno"    # I
    .param p2, "column"    # I
    .param p3, "comment"    # Ljava/lang/String;

    .line 342
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    if-nez v0, :cond_0

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 345
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/ast/Comment;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 346
    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v2

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v3, v3, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    invoke-direct {v0, v1, v2, v3, p3}, Lorg/mozilla/javascript/ast/Comment;-><init>(IILorg/mozilla/javascript/Token$CommentType;Ljava/lang/String;)V

    .line 347
    .local v0, "commentNode":Lorg/mozilla/javascript/ast/Comment;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v1, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->JSDOC:Lorg/mozilla/javascript/Token$CommentType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 348
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingLocalJsDocComments()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 349
    new-instance v1, Lorg/mozilla/javascript/ast/Comment;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 350
    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v4, v4, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    invoke-direct {v1, v2, v3, v4, p3}, Lorg/mozilla/javascript/ast/Comment;-><init>(IILorg/mozilla/javascript/Token$CommentType;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 351
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/javascript/ast/Comment;->setLineColumnNumber(II)V

    .line 353
    :cond_1
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/ast/Comment;->setLineColumnNumber(II)V

    .line 354
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 355
    return-void
.end method

.method private recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V
    .locals 6
    .param p1, "label"    # Lorg/mozilla/javascript/ast/Label;
    .param p2, "bundle"    # Lorg/mozilla/javascript/ast/LabeledStatement;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2198
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    const/16 v1, 0x74

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2199
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2200
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v0

    .line 2201
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    if-nez v1, :cond_1

    .line 2202
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    goto :goto_0

    .line 2204
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2205
    .local v1, "ls":Lorg/mozilla/javascript/ast/LabeledStatement;
    if-eqz v1, :cond_3

    .line 2206
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v2

    const-string v3, "msg.dup.label"

    if-eqz v2, :cond_2

    .line 2207
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabelByName(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Label;

    move-result-object v2

    .line 2208
    .local v2, "dup":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getAbsolutePosition()I

    move-result v4

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getLength()I

    move-result v5

    invoke-virtual {p0, v3, v4, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2210
    .end local v2    # "dup":Lorg/mozilla/javascript/ast/Label;
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getPosition()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getLength()I

    move-result v4

    invoke-virtual {p0, v3, v2, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2213
    .end local v1    # "ls":Lorg/mozilla/javascript/ast/LabeledStatement;
    :cond_3
    :goto_0
    invoke-virtual {p2, p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->addLabel(Lorg/mozilla/javascript/ast/Label;)V

    .line 2214
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2215
    return-void
.end method

.method private relExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2666
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->shiftExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2668
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2669
    .local v2, "opPos":I
    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    .line 2671
    :sswitch_0
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    if-eqz v3, :cond_0

    goto :goto_1

    .line 2678
    :cond_0
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2679
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->shiftExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2680
    goto :goto_0

    .line 2682
    :goto_1
    nop

    .line 2684
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xe -> :sswitch_1
        0xf -> :sswitch_1
        0x10 -> :sswitch_1
        0x11 -> :sswitch_1
        0x39 -> :sswitch_0
        0x3a -> :sswitch_1
    .end sparse-switch
.end method

.method private restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V
    .locals 1
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/Loop;

    .line 535
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Loop;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 536
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Loop;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/Loop;->setRelative(I)V

    .line 538
    :cond_0
    return-void
.end method

.method private returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "tt"    # I
    .param p2, "exprContext"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2076
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v0

    const-string v1, "msg.bad.yield"

    const/4 v2, 0x4

    if-nez v0, :cond_1

    .line 2077
    if-ne p1, v2, :cond_0

    const-string v0, "msg.bad.return"

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2079
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2080
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    .local v0, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .local v3, "column":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v4, "pos":I
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2082
    .local v5, "end":I
    const/4 v6, 0x0

    .line 2083
    .local v6, "yieldStar":Z
    const/16 v7, 0x4e

    const/16 v8, 0xc8

    if-ne p1, v7, :cond_2

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 2084
    invoke-virtual {v7}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v7

    if-lt v7, v8, :cond_2

    .line 2085
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    const/16 v9, 0x17

    if-ne v7, v9, :cond_2

    .line 2086
    const/4 v6, 0x1

    .line 2087
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2090
    :cond_2
    const/4 v7, 0x0

    .line 2092
    .local v7, "e":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    goto :goto_1

    .line 2102
    :sswitch_0
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v9}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v9

    if-ge v9, v8, :cond_3

    .line 2104
    goto :goto_2

    .line 2100
    :sswitch_1
    goto :goto_2

    .line 2108
    :cond_3
    :goto_1
    const/4 v8, 0x0

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 2109
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    .line 2112
    :goto_2
    iget v8, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 2115
    .local v8, "before":I
    const-string v9, ""

    if-ne p1, v2, :cond_5

    .line 2116
    iget v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    if-nez v7, :cond_4

    const/4 v2, 0x2

    :cond_4
    or-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 2117
    new-instance v1, Lorg/mozilla/javascript/ast/ReturnStatement;

    sub-int v2, v5, v4

    invoke-direct {v1, v4, v2, v7}, Lorg/mozilla/javascript/ast/ReturnStatement;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2120
    .local v1, "ret":Lorg/mozilla/javascript/ast/AstNode;
    iget v2, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    const/4 v10, 0x6

    invoke-static {v8, v2, v10}, Lorg/mozilla/javascript/Parser;->nowAllSet(III)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 2121
    const-string v2, "msg.return.inconsistent"

    sub-int v10, v5, v4

    invoke-virtual {p0, v2, v9, v4, v10}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_3

    .line 2123
    .end local v1    # "ret":Lorg/mozilla/javascript/ast/AstNode;
    :cond_5
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2124
    :cond_6
    iget v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 2125
    new-instance v1, Lorg/mozilla/javascript/ast/Yield;

    sub-int v2, v5, v4

    invoke-direct {v1, v4, v2, v7, v6}, Lorg/mozilla/javascript/ast/Yield;-><init>(IILorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2126
    .restart local v1    # "ret":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2127
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setIsGenerator()V

    .line 2128
    if-nez p2, :cond_7

    .line 2129
    invoke-virtual {v1, v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2130
    new-instance v2, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;)V

    move-object v1, v2

    .line 2135
    :cond_7
    :goto_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v2

    if-eqz v2, :cond_a

    iget v2, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 2136
    const/16 v10, 0xc

    invoke-static {v8, v2, v10}, Lorg/mozilla/javascript/Parser;->nowAllSet(III)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 2137
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 2138
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v10

    if-nez v10, :cond_a

    .line 2139
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v10, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v10

    .line 2140
    .local v10, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v10, :cond_9

    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v11

    if-nez v11, :cond_8

    goto :goto_4

    .line 2143
    :cond_8
    const-string v9, "msg.generator.returns"

    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v9, v11}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 2141
    :cond_9
    :goto_4
    const-string v11, "msg.anon.generator.returns"

    invoke-virtual {p0, v11, v9}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2148
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v10    # "name":Lorg/mozilla/javascript/ast/Name;
    :cond_a
    :goto_5
    invoke-virtual {v1, v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2149
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_1
        0x0 -> :sswitch_1
        0x1 -> :sswitch_1
        0x4e -> :sswitch_0
        0x5b -> :sswitch_1
        0x5d -> :sswitch_1
        0x5f -> :sswitch_1
        0x61 -> :sswitch_1
    .end sparse-switch
.end method

.method private saveNameTokenData(ILjava/lang/String;II)V
    .locals 0
    .param p1, "pos"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "lineno"    # I
    .param p4, "column"    # I

    .line 4237
    iput p1, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 4238
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 4239
    iput p3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 4240
    iput p4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenColumn:I

    .line 4241
    return-void
.end method

.method private setupDefaultValues(Ljava/lang/String;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ILorg/mozilla/javascript/Parser$Transformer;)V
    .locals 6
    .param p1, "tempName"    # Ljava/lang/String;
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p3, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p4, "setOp"    # I
    .param p5, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;

    .line 4572
    if-eqz p3, :cond_2

    .line 4577
    if-eqz p5, :cond_0

    invoke-interface {p5, p3}, Lorg/mozilla/javascript/Parser$Transformer;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p3

    .line 4579
    .local v0, "defaultRvalue":Lorg/mozilla/javascript/Node;
    :goto_0
    new-instance v1, Lorg/mozilla/javascript/Node;

    new-instance v2, Lorg/mozilla/javascript/Node;

    .line 4582
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    const-string/jumbo v4, "undefined"

    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    const/16 v5, 0x33

    invoke-direct {v2, v5, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4584
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    const/16 v4, 0x73

    invoke-direct {v1, v4, v2, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4586
    .local v1, "cond_default":Lorg/mozilla/javascript/Node;
    if-nez p5, :cond_1

    .line 4587
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2, v1, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->putDestructuringRvalues(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4590
    :cond_1
    new-instance v2, Lorg/mozilla/javascript/Node;

    .line 4591
    const/16 v3, 0x36

    const/4 v4, 0x0

    invoke-virtual {p0, v3, p1, v4}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-direct {v2, p4, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4592
    .local v2, "set_default":Lorg/mozilla/javascript/Node;
    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4594
    .end local v0    # "defaultRvalue":Lorg/mozilla/javascript/Node;
    .end local v1    # "cond_default":Lorg/mozilla/javascript/Node;
    .end local v2    # "set_default":Lorg/mozilla/javascript/Node;
    :cond_2
    return-void
.end method

.method private shiftExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2688
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->addExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2690
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2691
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2699
    goto :goto_1

    .line 2695
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2696
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->addExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2697
    goto :goto_0

    .line 2701
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private statement()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1259
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1261
    .local v0, "pos":I
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statementHelper()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 1262
    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v1, :cond_3

    .line 1263
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->hasSideEffects()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1264
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v2

    .line 1265
    .local v2, "beg":I
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->lineBeginningFor(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1266
    .end local v2    # "beg":I
    .local v3, "beg":I
    nop

    .line 1267
    instance-of v2, v1, Lorg/mozilla/javascript/ast/EmptyStatement;

    if-eqz v2, :cond_0

    .line 1268
    const-string v2, "msg.extra.trailing.semi"

    goto :goto_0

    .line 1269
    :cond_0
    const-string v2, "msg.no.side.effects"

    :goto_0
    const-string v4, ""

    .line 1272
    invoke-static {v1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v3

    .line 1266
    invoke-virtual {p0, v2, v4, v3, v5}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1274
    .end local v3    # "beg":I
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    .line 1275
    .local v2, "ntt":I
    const/16 v3, 0xaf

    if-ne v2, v3, :cond_2

    .line 1276
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 1277
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 1278
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1279
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1281
    :cond_2
    return-object v1

    .line 1285
    .end local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .end local v2    # "ntt":I
    :cond_3
    goto :goto_1

    .line 1283
    :catch_0
    move-exception v1

    .line 1290
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v1

    .line 1291
    .local v1, "tt":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1292
    sparse-switch v1, :sswitch_data_0

    .line 1299
    .end local v1    # "tt":I
    goto :goto_1

    .line 1297
    .restart local v1    # "tt":I
    :sswitch_0
    nop

    .line 1303
    .end local v1    # "tt":I
    new-instance v1, Lorg/mozilla/javascript/ast/EmptyStatement;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-direct {v1, v0, v2}, Lorg/mozilla/javascript/ast/EmptyStatement;-><init>(II)V

    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_0
        0x0 -> :sswitch_0
        0x1 -> :sswitch_0
        0x5b -> :sswitch_0
    .end sparse-switch
.end method

.method private statementHelper()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1308
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 1310
    :cond_0
    const/4 v0, 0x0

    .line 1311
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1314
    .local v2, "pos":I
    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    .line 1409
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v5

    .line 1410
    .local v5, "lineno":I
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getTokenColumn()I

    move-result v6

    .line 1411
    .local v6, "column":I
    new-instance v7, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v8

    goto/16 :goto_0

    .line 1404
    .end local v5    # "lineno":I
    .end local v6    # "column":I
    :sswitch_0
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    .line 1405
    return-object v0

    .line 1371
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1372
    new-instance v3, Lorg/mozilla/javascript/ast/KeywordLiteral;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v5, v6

    invoke-direct {v3, v4, v5, v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    .line 1373
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .local v3, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 1374
    goto/16 :goto_1

    .line 1361
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->letStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1362
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v0, v3, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    const/16 v4, 0x5b

    if-ne v0, v4, :cond_1

    goto/16 :goto_1

    .line 1363
    :cond_1
    return-object v3

    .line 1346
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v3, :cond_2

    .line 1347
    const-string v3, "msg.no.with.strict"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1349
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->withStatement()Lorg/mozilla/javascript/ast/WithStatement;

    move-result-object v3

    return-object v3

    .line 1353
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1354
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v3

    .line 1355
    .local v3, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v5

    .line 1356
    .local v5, "column":I
    iget v6, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v6, v7, v4}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0

    .line 1357
    invoke-virtual {v0, v3, v5}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 1358
    move-object v3, v0

    goto/16 :goto_1

    .line 1342
    .end local v3    # "lineno":I
    .end local v5    # "column":I
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->continueStatement()Lorg/mozilla/javascript/ast/ContinueStatement;

    move-result-object v3

    .line 1343
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .local v3, "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_1

    .line 1338
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->breakStatement()Lorg/mozilla/javascript/ast/BreakStatement;

    move-result-object v3

    .line 1339
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_1

    .line 1328
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->forLoop()Lorg/mozilla/javascript/ast/Loop;

    move-result-object v3

    return-object v3

    .line 1325
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->doLoop()Lorg/mozilla/javascript/ast/DoLoop;

    move-result-object v3

    return-object v3

    .line 1322
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->whileLoop()Lorg/mozilla/javascript/ast/WhileLoop;

    move-result-object v3

    return-object v3

    .line 1395
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->defaultXmlNamespace()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1396
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1319
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->switchStatement()Lorg/mozilla/javascript/ast/SwitchStatement;

    move-result-object v3

    return-object v3

    .line 1316
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->ifStatement()Lorg/mozilla/javascript/ast/IfStatement;

    move-result-object v3

    return-object v3

    .line 1391
    :sswitch_d
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1392
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v3

    return-object v3

    .line 1377
    :sswitch_e
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->block()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    return-object v3

    .line 1384
    :sswitch_f
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1385
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1386
    new-instance v3, Lorg/mozilla/javascript/ast/EmptyStatement;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, v2

    invoke-direct {v3, v2, v4}, Lorg/mozilla/javascript/ast/EmptyStatement;-><init>(II)V

    .line 1387
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    invoke-virtual {v3, v0, v4}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 1388
    return-object v3

    .line 1331
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_10
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->tryStatement()Lorg/mozilla/javascript/ast/TryStatement;

    move-result-object v3

    return-object v3

    .line 1334
    :sswitch_11
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->throwStatement()Lorg/mozilla/javascript/ast/ThrowStatement;

    move-result-object v3

    .line 1335
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1399
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_12
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nameOrLabel()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1400
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v0, v3, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v0, :cond_3

    goto :goto_1

    .line 1401
    :cond_3
    return-object v3

    .line 1367
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_13
    invoke-direct {p0, v1, v3}, Lorg/mozilla/javascript/Parser;->returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1368
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1380
    .end local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_14
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1381
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 1411
    .local v5, "lineno":I
    .restart local v6    # "column":I
    :goto_0
    xor-int/2addr v4, v8

    invoke-direct {v7, v3, v4}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v3, v7

    .line 1412
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v3    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v5, v6}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 1416
    .end local v5    # "lineno":I
    .end local v6    # "column":I
    :goto_1
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1417
    return-object v3

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_14
        0x4 -> :sswitch_13
        0x2c -> :sswitch_12
        0x37 -> :sswitch_11
        0x4e -> :sswitch_13
        0x5a -> :sswitch_10
        0x5b -> :sswitch_f
        0x5e -> :sswitch_e
        0x7a -> :sswitch_d
        0x7d -> :sswitch_c
        0x7f -> :sswitch_b
        0x81 -> :sswitch_a
        0x82 -> :sswitch_9
        0x83 -> :sswitch_8
        0x84 -> :sswitch_7
        0x85 -> :sswitch_6
        0x86 -> :sswitch_5
        0x87 -> :sswitch_4
        0x88 -> :sswitch_3
        0xa7 -> :sswitch_2
        0xa8 -> :sswitch_4
        0xae -> :sswitch_1
        0xaf -> :sswitch_0
    .end sparse-switch
.end method

.method private statements()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1227
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    return-object v0
.end method

.method private statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 4
    .param p1, "parent"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1212
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x5e

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 1213
    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1214
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1215
    .local v0, "pos":I
    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_0

    :cond_1
    new-instance v1, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/Block;-><init>(I)V

    .line 1216
    .local v1, "block":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 1219
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    move v3, v2

    .local v3, "tt":I
    if-lez v2, :cond_2

    const/16 v2, 0x5f

    if-eq v3, v2, :cond_2

    .line 1220
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->addChild(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_1

    .line 1222
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 1223
    return-object v1
.end method

.method private switchStatement()Lorg/mozilla/javascript/ast/SwitchStatement;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1477
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1478
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1479
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1481
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/SwitchStatement;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/SwitchStatement;-><init>(I)V

    .line 1482
    .local v1, "pn":Lorg/mozilla/javascript/ast/SwitchStatement;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLineColumnNumber(II)V

    .line 1483
    const/16 v2, 0x60

    const-string v3, "msg.no.paren.switch"

    const/4 v4, 0x1

    invoke-direct {p0, v2, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLp(I)V

    .line 1485
    :cond_1
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1486
    .local v3, "discriminant":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/SwitchStatement;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1487
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)V

    .line 1490
    :try_start_0
    const-string v5, "msg.no.paren.after.switch"

    const/16 v6, 0x61

    invoke-direct {p0, v6, v5, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1491
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v5, v0

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/ast/SwitchStatement;->setRp(I)V

    .line 1493
    :cond_2
    const-string v5, "msg.no.brace.switch"

    const/16 v6, 0x5e

    invoke-direct {p0, v6, v5, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1495
    const/4 v5, 0x0

    .line 1499
    .local v5, "hasDefault":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v6

    .line 1500
    .local v6, "tt":I
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1501
    .local v7, "casePos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v8

    .local v8, "caseLineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1502
    .local v9, "caseColumn":I
    const/4 v10, 0x0

    .line 1503
    .local v10, "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    const-string v11, "msg.no.colon.case"

    const/16 v12, 0x74

    sparse-switch v6, :sswitch_data_0

    .line 1525
    :try_start_1
    const-string v2, "msg.bad.switch"

    goto/16 :goto_4

    .line 1521
    :sswitch_0
    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    sub-int/2addr v12, v4

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/javascript/ast/AstNode;

    .line 1522
    .local v11, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/ast/SwitchStatement;->addChild(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1523
    goto :goto_0

    .line 1514
    .end local v11    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_1
    if-eqz v5, :cond_3

    .line 1515
    const-string v13, "msg.double.switch.default"

    invoke-virtual {p0, v13}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1517
    :cond_3
    const/4 v5, 0x1

    .line 1518
    invoke-direct {p0, v12, v11, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1519
    goto :goto_1

    .line 1509
    :sswitch_2
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v13

    move-object v10, v13

    .line 1510
    invoke-direct {p0, v12, v11, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1511
    nop

    .line 1529
    :goto_1
    new-instance v11, Lorg/mozilla/javascript/ast/SwitchCase;

    invoke-direct {v11, v7}, Lorg/mozilla/javascript/ast/SwitchCase;-><init>(I)V

    .line 1530
    .local v11, "caseNode":Lorg/mozilla/javascript/ast/SwitchCase;
    invoke-virtual {v11, v10}, Lorg/mozilla/javascript/ast/SwitchCase;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1531
    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v12, v0

    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/ast/SwitchCase;->setLength(I)V

    .line 1532
    invoke-virtual {v11, v8, v9}, Lorg/mozilla/javascript/ast/SwitchCase;->setLineColumnNumber(II)V

    .line 1534
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v12

    move v6, v12

    const/16 v13, 0x5f

    if-eq v12, v13, :cond_6

    const/16 v12, 0x80

    if-eq v6, v12, :cond_6

    const/16 v12, 0x81

    if-eq v6, v12, :cond_6

    if-eqz v6, :cond_6

    .line 1538
    const/16 v12, 0xaf

    if-ne v6, v12, :cond_5

    .line 1539
    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v13, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    sub-int/2addr v13, v4

    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/mozilla/javascript/ast/Comment;

    .line 1540
    .local v12, "inlineComment":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/SwitchCase;->getInlineComment()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v13

    if-nez v13, :cond_4

    .line 1541
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v13

    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/SwitchCase;->getLineno()I

    move-result v14

    if-ne v13, v14, :cond_4

    .line 1542
    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/ast/SwitchCase;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_3

    .line 1544
    :cond_4
    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/ast/SwitchCase;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1546
    :goto_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1547
    goto :goto_2

    .line 1549
    .end local v12    # "inlineComment":Lorg/mozilla/javascript/ast/Comment;
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v12

    .line 1550
    .local v12, "nextStmt":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/ast/SwitchCase;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1551
    .end local v12    # "nextStmt":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 1552
    :cond_6
    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/ast/SwitchStatement;->addCase(Lorg/mozilla/javascript/ast/SwitchCase;)V

    .line 1553
    .end local v7    # "casePos":I
    .end local v8    # "caseLineno":I
    .end local v9    # "caseColumn":I
    .end local v10    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    .end local v11    # "caseNode":Lorg/mozilla/javascript/ast/SwitchCase;
    goto/16 :goto_0

    .line 1505
    .restart local v7    # "casePos":I
    .restart local v8    # "caseLineno":I
    .restart local v9    # "caseColumn":I
    .restart local v10    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLength(I)V

    .line 1506
    goto :goto_5

    .line 1525
    :goto_4
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1526
    nop

    .line 1555
    .end local v5    # "hasDefault":Z
    .end local v6    # "tt":I
    .end local v7    # "casePos":I
    .end local v8    # "caseLineno":I
    .end local v9    # "caseColumn":I
    .end local v10    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    :goto_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitSwitch()V

    .line 1556
    nop

    .line 1557
    return-object v1

    .line 1555
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitSwitch()V

    .line 1556
    throw v2

    :sswitch_data_0
    .sparse-switch
        0x5f -> :sswitch_3
        0x80 -> :sswitch_2
        0x81 -> :sswitch_1
        0xaf -> :sswitch_0
    .end sparse-switch
.end method

.method private taggedTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 4
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3059
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 3060
    .local v0, "templateLiteral":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v1, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    invoke-direct {v1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;-><init>()V

    .line 3061
    .local v1, "tagged":Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3062
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->setTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3063
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->setLineColumnNumber(II)V

    .line 3064
    return-object v1
.end method

.method private templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "isTaggedLiteral"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4103
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0xb4

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 4104
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .local v2, "end":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v3

    .local v3, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v4

    .line 4105
    .local v4, "column":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 4106
    .local v5, "elements":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v6, Lorg/mozilla/javascript/ast/TemplateLiteral;

    invoke-direct {v6, v0}, Lorg/mozilla/javascript/ast/TemplateLiteral;-><init>(I)V

    .line 4108
    .local v6, "pn":Lorg/mozilla/javascript/ast/TemplateLiteral;
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/4 v8, 0x1

    add-int/2addr v7, v8

    .line 4109
    .local v7, "posChars":I
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v9, p1}, Lorg/mozilla/javascript/TokenStream;->readTemplateLiteral(Z)I

    move-result v9

    .line 4110
    .local v9, "tt":I
    :goto_0
    const/16 v10, 0xb6

    if-ne v9, v10, :cond_1

    .line 4111
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4112
    const/4 v10, 0x0

    invoke-direct {p0, v10}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4113
    const/16 v10, 0x5f

    const-string v11, "msg.syntax"

    invoke-direct {p0, v10, v11, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 4114
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    add-int/lit8 v7, v10, 0x1

    .line 4115
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10, p1}, Lorg/mozilla/javascript/TokenStream;->readTemplateLiteral(Z)I

    move-result v9

    goto :goto_0

    .line 4117
    :cond_1
    const/4 v8, -0x1

    if-ne v9, v8, :cond_2

    .line 4118
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v1

    return-object v1

    .line 4120
    :cond_2
    if-ne v9, v1, :cond_3

    .line 4121
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4122
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 4123
    .end local v2    # "end":I
    .local v1, "end":I
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/TemplateLiteral;->setElements(Ljava/util/List;)V

    .line 4124
    sub-int v2, v1, v0

    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/TemplateLiteral;->setLength(I)V

    .line 4125
    invoke-virtual {v6, v3, v4}, Lorg/mozilla/javascript/ast/TemplateLiteral;->setLineColumnNumber(II)V

    .line 4127
    return-object v6

    .line 4120
    .end local v1    # "end":I
    .restart local v2    # "end":I
    :cond_3
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method

.method private throwStatement()Lorg/mozilla/javascript/ast/ThrowStatement;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1916
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x37

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1917
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1918
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .local v1, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .line 1919
    .local v2, "column":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 1922
    const-string v3, "msg.bad.throw.eol"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1924
    :cond_1
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1925
    .local v3, "expr":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v4, Lorg/mozilla/javascript/ast/ThrowStatement;

    invoke-direct {v4, v0, v3}, Lorg/mozilla/javascript/ast/ThrowStatement;-><init>(ILorg/mozilla/javascript/ast/AstNode;)V

    .line 1926
    .local v4, "pn":Lorg/mozilla/javascript/ast/ThrowStatement;
    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/ast/ThrowStatement;->setLineColumnNumber(II)V

    .line 1927
    return-object v4
.end method

.method private tryStatement()Lorg/mozilla/javascript/ast/TryStatement;
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1771
    move-object/from16 v1, p0

    iget v0, v1, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v2, 0x5a

    if-eq v0, v2, :cond_0

    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1772
    :cond_0
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1775
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 1777
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v3, "tryPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v4

    .local v4, "lineno":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v5

    .local v5, "column":I
    const/4 v6, -0x1

    .line 1779
    .local v6, "finallyPos":I
    new-instance v0, Lorg/mozilla/javascript/ast/TryStatement;

    invoke-direct {v0, v3}, Lorg/mozilla/javascript/ast/TryStatement;-><init>(I)V

    move-object v7, v0

    .line 1781
    .local v7, "pn":Lorg/mozilla/javascript/ast/TryStatement;
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    move v8, v0

    .line 1782
    .local v8, "lctt":I
    :goto_0
    const/16 v0, 0xaf

    const/4 v9, 0x1

    if-ne v8, v0, :cond_1

    .line 1783
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v9

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Comment;

    .line 1784
    .local v0, "commentNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1785
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1786
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v8

    .line 1787
    .end local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    goto :goto_0

    .line 1788
    :cond_1
    const/16 v10, 0x5e

    if-eq v8, v10, :cond_2

    .line 1789
    const-string v11, "msg.no.brace.try"

    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1791
    :cond_2
    invoke-direct {v1, v7}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    .line 1792
    .local v11, "tryBlock":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v11}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v12

    .line 1794
    .local v12, "tryEnd":I
    const/4 v13, 0x0

    .line 1796
    .local v13, "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    const/4 v14, 0x0

    .line 1797
    .local v14, "sawDefaultCatch":Z
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v15

    .line 1798
    .local v15, "peek":I
    :goto_1
    if-ne v15, v0, :cond_3

    .line 1799
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v9

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Comment;

    .line 1800
    .restart local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1801
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1802
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v15

    .line 1803
    .end local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    const/16 v0, 0xaf

    const/16 v10, 0x5e

    goto :goto_1

    .line 1804
    :cond_3
    const/16 v10, 0x89

    if-ne v15, v10, :cond_f

    .line 1805
    :goto_2
    invoke-direct {v1, v10, v9}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v16

    if-eqz v16, :cond_e

    .line 1806
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v16

    .line 1807
    .local v16, "catchLineNum":I
    if-eqz v14, :cond_4

    .line 1808
    const-string v10, "msg.catch.unreachable"

    invoke-virtual {v1, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1810
    :cond_4
    iget-object v10, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1811
    .local v10, "catchPos":I
    const/16 v17, -0x1

    .line 1812
    .local v17, "lp":I
    const/16 v18, -0x1

    .line 1813
    .local v18, "rp":I
    const/16 v19, -0x1

    .line 1814
    .local v19, "guardPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v9

    .line 1815
    .local v9, "catchLine":I
    move/from16 v20, v3

    .end local v3    # "tryPos":I
    .local v20, "tryPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 1816
    .local v3, "catchColumn":I
    const/16 v21, 0x0

    .line 1817
    .local v21, "varName":Lorg/mozilla/javascript/ast/Name;
    const/16 v22, 0x0

    .line 1819
    .local v22, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v23

    const-string v0, "msg.no.paren.catch"

    packed-switch v23, :pswitch_data_0

    .line 1860
    :pswitch_0
    move/from16 v23, v6

    move/from16 v24, v8

    const/16 v8, 0x5e

    .end local v6    # "finallyPos":I
    .end local v8    # "lctt":I
    .local v23, "finallyPos":I
    .local v24, "lctt":I
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1822
    .end local v23    # "finallyPos":I
    .end local v24    # "lctt":I
    .restart local v6    # "finallyPos":I
    .restart local v8    # "lctt":I
    :pswitch_1
    const/16 v0, 0x60

    move/from16 v23, v6

    const/4 v6, 0x1

    .end local v6    # "finallyPos":I
    .restart local v23    # "finallyPos":I
    invoke-direct {v1, v0, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    .line 1823
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1824
    .end local v17    # "lp":I
    .local v0, "lp":I
    move/from16 v17, v0

    .end local v0    # "lp":I
    .restart local v17    # "lp":I
    const/16 v0, 0x2c

    move/from16 v24, v8

    .end local v8    # "lctt":I
    .restart local v24    # "lctt":I
    const-string v8, "msg.bad.catchcond"

    invoke-direct {v1, v0, v8, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1826
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    .line 1827
    .end local v21    # "varName":Lorg/mozilla/javascript/ast/Name;
    .local v0, "varName":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v6

    .line 1828
    .local v6, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v6, :cond_5

    .line 1829
    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/ast/Name;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1831
    :cond_5
    move-object/from16 v21, v0

    .end local v0    # "varName":Lorg/mozilla/javascript/ast/Name;
    .restart local v21    # "varName":Lorg/mozilla/javascript/ast/Name;
    invoke-virtual/range {v21 .. v21}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1832
    .local v0, "varNameString":Ljava/lang/String;
    move-object/from16 v25, v6

    .end local v6    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .local v25, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    iget-boolean v6, v1, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v6, :cond_7

    .line 1833
    const-string v6, "eval"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 1834
    const-string v6, "arguments"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 1835
    :cond_6
    const-string v6, "msg.bad.id.strict"

    invoke-virtual {v1, v6, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1839
    :cond_7
    const/16 v6, 0x7d

    move-object/from16 v26, v0

    const/4 v0, 0x1

    .end local v0    # "varNameString":Ljava/lang/String;
    .local v26, "varNameString":Ljava/lang/String;
    invoke-direct {v1, v6, v0}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1840
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1841
    .end local v19    # "guardPos":I
    .local v0, "guardPos":I
    const/4 v6, 0x0

    invoke-direct {v1, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    move/from16 v19, v0

    move-object/from16 v22, v6

    .end local v22    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .local v6, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_3

    .line 1843
    .end local v0    # "guardPos":I
    .end local v6    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v19    # "guardPos":I
    .restart local v22    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    :cond_8
    const/4 v0, 0x1

    move v14, v0

    .line 1846
    :goto_3
    const/16 v0, 0x61

    const/4 v6, 0x1

    invoke-direct {v1, v0, v8, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1847
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    move/from16 v18, v0

    .line 1849
    :cond_9
    const-string v0, "msg.no.brace.catchblock"

    const/16 v8, 0x5e

    invoke-direct {v1, v8, v0, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1851
    .end local v25    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .end local v26    # "varNameString":Ljava/lang/String;
    move/from16 v6, v17

    move/from16 v8, v18

    move/from16 v17, v12

    move-object/from16 v18, v13

    move/from16 v12, v19

    move-object/from16 v13, v21

    move/from16 v19, v14

    move-object/from16 v14, v22

    goto :goto_5

    .line 1853
    .end local v23    # "finallyPos":I
    .end local v24    # "lctt":I
    .local v6, "finallyPos":I
    .restart local v8    # "lctt":I
    :pswitch_2
    move/from16 v23, v6

    move/from16 v24, v8

    const/4 v6, 0x1

    const/16 v8, 0x5e

    .end local v6    # "finallyPos":I
    .end local v8    # "lctt":I
    .restart local v23    # "finallyPos":I
    .restart local v24    # "lctt":I
    iget-object v6, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    const/16 v8, 0xc8

    if-lt v6, v8, :cond_a

    .line 1854
    const/4 v6, 0x1

    const/16 v8, 0x5e

    invoke-direct {v1, v8, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    goto :goto_4

    .line 1856
    :cond_a
    const/16 v8, 0x5e

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1858
    nop

    .line 1864
    :goto_4
    move/from16 v6, v17

    move/from16 v8, v18

    move/from16 v17, v12

    move-object/from16 v18, v13

    move/from16 v12, v19

    move-object/from16 v13, v21

    move/from16 v19, v14

    move-object/from16 v14, v22

    .end local v21    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v22    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .local v6, "lp":I
    .local v8, "rp":I
    .local v12, "guardPos":I
    .local v13, "varName":Lorg/mozilla/javascript/ast/Name;
    .local v14, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .local v17, "tryEnd":I
    .local v18, "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .local v19, "sawDefaultCatch":Z
    :goto_5
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0, v10}, Lorg/mozilla/javascript/ast/Scope;-><init>(I)V

    move-object/from16 v21, v0

    .line 1865
    .local v21, "catchScope":Lorg/mozilla/javascript/ast/Scope;
    new-instance v0, Lorg/mozilla/javascript/ast/CatchClause;

    invoke-direct {v0, v10}, Lorg/mozilla/javascript/ast/CatchClause;-><init>(I)V

    move-object/from16 v22, v0

    .line 1866
    .local v22, "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    move/from16 v25, v10

    move-object/from16 v10, v22

    .end local v22    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .local v10, "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .local v25, "catchPos":I
    invoke-virtual {v10, v9, v3}, Lorg/mozilla/javascript/ast/CatchClause;->setLineColumnNumber(II)V

    .line 1867
    move/from16 v22, v3

    move-object/from16 v3, v21

    .end local v21    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .local v3, "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .local v22, "catchColumn":I
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1869
    :try_start_0
    invoke-direct {v1, v3}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1871
    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1872
    nop

    .line 1874
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v0

    .line 1875
    .end local v17    # "tryEnd":I
    .local v0, "tryEnd":I
    invoke-virtual {v10, v13}, Lorg/mozilla/javascript/ast/CatchClause;->setVarName(Lorg/mozilla/javascript/ast/Name;)V

    .line 1876
    invoke-virtual {v10, v14}, Lorg/mozilla/javascript/ast/CatchClause;->setCatchCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1877
    invoke-virtual {v10, v3}, Lorg/mozilla/javascript/ast/CatchClause;->setBody(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1878
    move/from16 v17, v0

    const/4 v0, -0x1

    .end local v0    # "tryEnd":I
    .restart local v17    # "tryEnd":I
    if-eq v12, v0, :cond_b

    .line 1879
    sub-int v0, v12, v25

    invoke-virtual {v10, v0}, Lorg/mozilla/javascript/ast/CatchClause;->setIfPosition(I)V

    .line 1881
    :cond_b
    invoke-virtual {v10, v6, v8}, Lorg/mozilla/javascript/ast/CatchClause;->setParens(II)V

    .line 1883
    const/16 v0, 0x5f

    move-object/from16 v21, v3

    .end local v3    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v21    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    const-string v3, "msg.no.brace.after.body"

    move/from16 v26, v6

    const/4 v6, 0x1

    .end local v6    # "lp":I
    .local v26, "lp":I
    invoke-direct {v1, v0, v3, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .end local v17    # "tryEnd":I
    .restart local v0    # "tryEnd":I
    goto :goto_6

    .end local v0    # "tryEnd":I
    .restart local v17    # "tryEnd":I
    :cond_c
    move/from16 v0, v17

    .line 1884
    .end local v17    # "tryEnd":I
    .restart local v0    # "tryEnd":I
    :goto_6
    sub-int v3, v0, v25

    invoke-virtual {v10, v3}, Lorg/mozilla/javascript/ast/CatchClause;->setLength(I)V

    .line 1885
    if-nez v18, :cond_d

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .end local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .local v3, "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    goto :goto_7

    .end local v3    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .restart local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    :cond_d
    move-object/from16 v3, v18

    .line 1886
    .end local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .restart local v3    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    :goto_7
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1887
    .end local v8    # "rp":I
    .end local v9    # "catchLine":I
    .end local v10    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .end local v12    # "guardPos":I
    .end local v13    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v14    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v16    # "catchLineNum":I
    .end local v21    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v22    # "catchColumn":I
    .end local v25    # "catchPos":I
    .end local v26    # "lp":I
    move v12, v0

    move-object v13, v3

    move/from16 v14, v19

    move/from16 v3, v20

    move/from16 v6, v23

    move/from16 v8, v24

    const/4 v9, 0x1

    const/16 v10, 0x89

    goto/16 :goto_2

    .line 1871
    .end local v0    # "tryEnd":I
    .local v3, "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v6    # "lp":I
    .restart local v8    # "rp":I
    .restart local v9    # "catchLine":I
    .restart local v10    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .restart local v12    # "guardPos":I
    .restart local v13    # "varName":Lorg/mozilla/javascript/ast/Name;
    .restart local v14    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v16    # "catchLineNum":I
    .restart local v17    # "tryEnd":I
    .restart local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .restart local v22    # "catchColumn":I
    .restart local v25    # "catchPos":I
    :catchall_0
    move-exception v0

    move-object/from16 v21, v3

    move/from16 v26, v6

    .end local v3    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v6    # "lp":I
    .restart local v21    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v26    # "lp":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1872
    throw v0

    .line 1805
    .end local v9    # "catchLine":I
    .end local v10    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .end local v16    # "catchLineNum":I
    .end local v17    # "tryEnd":I
    .end local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .end local v19    # "sawDefaultCatch":Z
    .end local v20    # "tryPos":I
    .end local v21    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v22    # "catchColumn":I
    .end local v23    # "finallyPos":I
    .end local v24    # "lctt":I
    .end local v25    # "catchPos":I
    .end local v26    # "lp":I
    .local v3, "tryPos":I
    .local v6, "finallyPos":I
    .local v8, "lctt":I
    .local v12, "tryEnd":I
    .local v13, "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .local v14, "sawDefaultCatch":Z
    :cond_e
    move/from16 v20, v3

    move/from16 v23, v6

    move/from16 v24, v8

    move/from16 v17, v12

    move-object/from16 v18, v13

    .end local v3    # "tryPos":I
    .end local v6    # "finallyPos":I
    .end local v8    # "lctt":I
    .end local v12    # "tryEnd":I
    .end local v13    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .restart local v17    # "tryEnd":I
    .restart local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .restart local v20    # "tryPos":I
    .restart local v23    # "finallyPos":I
    .restart local v24    # "lctt":I
    const/16 v0, 0x8a

    const/4 v6, 0x1

    goto :goto_8

    .line 1888
    .end local v17    # "tryEnd":I
    .end local v18    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    .end local v20    # "tryPos":I
    .end local v23    # "finallyPos":I
    .end local v24    # "lctt":I
    .restart local v3    # "tryPos":I
    .restart local v6    # "finallyPos":I
    .restart local v8    # "lctt":I
    .restart local v12    # "tryEnd":I
    .restart local v13    # "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    :cond_f
    move/from16 v20, v3

    move/from16 v23, v6

    move/from16 v24, v8

    .end local v3    # "tryPos":I
    .end local v6    # "finallyPos":I
    .end local v8    # "lctt":I
    .restart local v20    # "tryPos":I
    .restart local v23    # "finallyPos":I
    .restart local v24    # "lctt":I
    const/16 v0, 0x8a

    if-eq v15, v0, :cond_10

    .line 1889
    const-string v3, "msg.try.no.catchfinally"

    const/4 v6, 0x1

    invoke-direct {v1, v0, v3, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    goto :goto_8

    .line 1888
    :cond_10
    const/4 v6, 0x1

    .line 1892
    :goto_8
    const/4 v3, 0x0

    .line 1893
    .local v3, "finallyBlock":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {v1, v0, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1894
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1895
    .end local v23    # "finallyPos":I
    .restart local v6    # "finallyPos":I
    invoke-direct {v1}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1896
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v12

    goto :goto_9

    .line 1893
    .end local v6    # "finallyPos":I
    .restart local v23    # "finallyPos":I
    :cond_11
    move/from16 v6, v23

    .line 1899
    .end local v23    # "finallyPos":I
    .restart local v6    # "finallyPos":I
    :goto_9
    sub-int v0, v12, v20

    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setLength(I)V

    .line 1900
    invoke-virtual {v7, v11}, Lorg/mozilla/javascript/ast/TryStatement;->setTryBlock(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1901
    invoke-virtual {v7, v13}, Lorg/mozilla/javascript/ast/TryStatement;->setCatchClauses(Ljava/util/List;)V

    .line 1902
    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/ast/TryStatement;->setFinallyBlock(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1903
    const/4 v0, -0x1

    if-eq v6, v0, :cond_12

    .line 1904
    sub-int v0, v6, v20

    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setFinallyPosition(I)V

    .line 1906
    :cond_12
    invoke-virtual {v7, v4, v5}, Lorg/mozilla/javascript/ast/TryStatement;->setLineColumnNumber(II)V

    .line 1908
    if-eqz v2, :cond_13

    .line 1909
    invoke-virtual {v7, v2}, Lorg/mozilla/javascript/ast/TryStatement;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1912
    :cond_13
    return-object v7

    :pswitch_data_0
    .packed-switch 0x5e
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private unaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2758
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2759
    .local v0, "tt":I
    const/16 v1, 0xaf

    if-ne v0, v1, :cond_0

    .line 2760
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2761
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    move-result v0

    .line 2765
    :cond_0
    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 2797
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2798
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 2799
    .local v2, "line":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    .line 2800
    .local v3, "column":I
    new-instance v4, Lorg/mozilla/javascript/ast/UpdateExpression;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {v4, v0, v5, v1}, Lorg/mozilla/javascript/ast/UpdateExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2801
    .local v4, "expr":Lorg/mozilla/javascript/ast/UpdateExpression;
    invoke-virtual {v4, v2, v3}, Lorg/mozilla/javascript/ast/UpdateExpression;->setLineColumnNumber(II)V

    .line 2802
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V

    .line 2803
    return-object v4

    .line 2806
    .end local v2    # "line":I
    .end local v3    # "column":I
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/UpdateExpression;
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2807
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .line 2808
    .local v1, "line":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .line 2809
    .local v2, "column":I
    new-instance v3, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v3, v0, v4, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2810
    .local v3, "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2811
    return-object v3

    .line 2770
    .end local v1    # "line":I
    .end local v2    # "column":I
    .end local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2771
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .line 2772
    .restart local v1    # "line":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .line 2773
    .restart local v2    # "column":I
    new-instance v3, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v3, v0, v4, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2774
    .restart local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2775
    return-object v3

    .line 2787
    .end local v1    # "line":I
    .end local v2    # "column":I
    .end local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2788
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .line 2789
    .restart local v1    # "line":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .line 2791
    .restart local v2    # "column":I
    new-instance v3, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    const/16 v6, 0x1d

    invoke-direct {v3, v6, v4, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2792
    .restart local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2793
    return-object v3

    .line 2778
    .end local v1    # "line":I
    .end local v2    # "column":I
    .end local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2779
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .line 2780
    .restart local v1    # "line":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .line 2782
    .restart local v2    # "column":I
    new-instance v3, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    const/16 v6, 0x1c

    invoke-direct {v3, v6, v4, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2783
    .restart local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineColumnNumber(II)V

    .line 2784
    return-object v3

    .line 2818
    .end local v1    # "line":I
    .end local v2    # "column":I
    .end local v3    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_5
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2819
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2820
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->xmlInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    return-object v1

    .line 2814
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2815
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v1

    return-object v1

    .line 2826
    :cond_1
    :goto_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 2828
    .local v2, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v0

    .line 2829
    const/16 v3, 0x77

    if-eq v0, v3, :cond_2

    const/16 v3, 0x78

    if-eq v0, v3, :cond_2

    .line 2830
    return-object v2

    .line 2832
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2833
    new-instance v3, Lorg/mozilla/javascript/ast/UpdateExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v3, v0, v4, v2, v1}, Lorg/mozilla/javascript/ast/UpdateExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2834
    .local v3, "uexpr":Lorg/mozilla/javascript/ast/UpdateExpression;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v1

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v4

    invoke-virtual {v3, v1, v4}, Lorg/mozilla/javascript/ast/UpdateExpression;->setLineColumnNumber(II)V

    .line 2835
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V

    .line 2836
    return-object v3

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_6
        0xe -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_3
        0x1a -> :sswitch_2
        0x1b -> :sswitch_2
        0x1f -> :sswitch_1
        0x20 -> :sswitch_2
        0x77 -> :sswitch_0
        0x78 -> :sswitch_0
        0x8b -> :sswitch_2
    .end sparse-switch
.end method

.method private variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;
    .locals 16
    .param p1, "declType"    # I
    .param p2, "pos"    # I
    .param p3, "isStatement"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2292
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/ast/VariableDeclaration;-><init>(I)V

    .line 2293
    .local v3, "pn":Lorg/mozilla/javascript/ast/VariableDeclaration;
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2294
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v4

    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setLineColumnNumber(II)V

    .line 2295
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v4

    .line 2296
    .local v4, "varjsdocNode":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v4, :cond_0

    .line 2297
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2303
    :cond_0
    :goto_0
    const/4 v5, 0x0

    .line 2304
    .local v5, "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v6, 0x0

    .line 2305
    .local v6, "name":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    .local v7, "tt":I
    iget-object v8, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2306
    .local v8, "kidPos":I
    iget-object v9, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2308
    .local v9, "end":I
    const/16 v10, 0x5c

    const/4 v11, 0x1

    if-eq v7, v10, :cond_4

    const/16 v10, 0x5e

    if-ne v7, v10, :cond_1

    goto :goto_1

    .line 2321
    :cond_1
    const/16 v10, 0x2c

    const-string v12, "msg.bad.var"

    invoke-direct {v0, v10, v12, v11}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2322
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v6

    .line 2323
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v10

    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v12

    invoke-virtual {v6, v10, v12}, Lorg/mozilla/javascript/ast/Name;->setLineColumnNumber(II)V

    .line 2324
    iget-boolean v10, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v10, :cond_3

    .line 2325
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v10

    .line 2326
    .local v10, "id":Ljava/lang/String;
    const-string v12, "eval"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    iget-object v12, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v12}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "arguments"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 2327
    :cond_2
    const-string v12, "msg.bad.id.strict"

    invoke-virtual {v0, v12, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2330
    .end local v10    # "id":Ljava/lang/String;
    :cond_3
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v10

    iget-boolean v12, v0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    invoke-virtual {v0, v1, v10, v12}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    goto :goto_2

    .line 2313
    :cond_4
    :goto_1
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2314
    invoke-static {v5}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    .line 2316
    instance-of v10, v5, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-nez v10, :cond_5

    .line 2317
    const-string v10, "msg.bad.assign.left"

    sub-int v12, v9, v8

    invoke-virtual {v0, v10, v8, v12}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2318
    :cond_5
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2333
    :goto_2
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v10

    .local v10, "lineno":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v12

    .line 2335
    .local v12, "column":I
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v13

    .line 2337
    .local v13, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    const/4 v14, 0x0

    .line 2338
    .local v14, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v15, 0x63

    invoke-direct {v0, v15, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v15

    if-eqz v15, :cond_6

    .line 2339
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v14

    .line 2340
    invoke-static {v14}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    .line 2343
    :cond_6
    new-instance v15, Lorg/mozilla/javascript/ast/VariableInitializer;

    sub-int v11, v9, v8

    invoke-direct {v15, v8, v11}, Lorg/mozilla/javascript/ast/VariableInitializer;-><init>(II)V

    .line 2344
    .local v15, "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    if-eqz v5, :cond_8

    .line 2345
    if-nez v14, :cond_7

    iget-boolean v11, v0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    if-nez v11, :cond_7

    .line 2346
    const-string v11, "msg.destruct.assign.no.init"

    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2348
    :cond_7
    invoke-virtual {v15, v5}, Lorg/mozilla/javascript/ast/VariableInitializer;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_3

    .line 2350
    :cond_8
    invoke-virtual {v15, v6}, Lorg/mozilla/javascript/ast/VariableInitializer;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2352
    :goto_3
    invoke-virtual {v15, v14}, Lorg/mozilla/javascript/ast/VariableInitializer;->setInitializer(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2353
    invoke-virtual {v15, v1}, Lorg/mozilla/javascript/ast/VariableInitializer;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2354
    invoke-virtual {v15, v13}, Lorg/mozilla/javascript/ast/VariableInitializer;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2355
    invoke-virtual {v15, v10, v12}, Lorg/mozilla/javascript/ast/VariableInitializer;->setLineColumnNumber(II)V

    .line 2356
    invoke-virtual {v3, v15}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addVariable(Lorg/mozilla/javascript/ast/VariableInitializer;)V

    .line 2358
    const/16 v11, 0x62

    const/4 v1, 0x1

    invoke-direct {v0, v11, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-nez v1, :cond_9

    .line 2360
    .end local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v7    # "tt":I
    .end local v8    # "kidPos":I
    .end local v10    # "lineno":I
    .end local v12    # "column":I
    .end local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v14    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v15    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    sub-int v1, v9, v2

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setLength(I)V

    .line 2361
    move/from16 v1, p3

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setIsStatement(Z)V

    .line 2362
    return-object v3

    .line 2358
    .restart local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .restart local v7    # "tt":I
    .restart local v8    # "kidPos":I
    .restart local v10    # "lineno":I
    .restart local v12    # "column":I
    .restart local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v14    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v15    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    :cond_9
    move/from16 v1, p3

    .line 2359
    .end local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v7    # "tt":I
    .end local v8    # "kidPos":I
    .end local v10    # "lineno":I
    .end local v12    # "column":I
    .end local v13    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v14    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v15    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    move/from16 v1, p1

    goto/16 :goto_0
.end method

.method private warnMissingSemi(II)V
    .locals 10
    .param p1, "pos"    # I
    .param p2, "end"    # I

    .line 4277
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4278
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 4279
    .local v0, "linep":[I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1, p2, v0}, Lorg/mozilla/javascript/TokenStream;->getLine(I[I)Ljava/lang/String;

    move-result-object v8

    .line 4283
    .local v8, "line":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    aget v1, v0, v2

    sub-int v1, p2, v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, p1

    .line 4284
    .local v5, "beg":I
    :goto_0
    if-eqz v8, :cond_1

    .line 4285
    sub-int v6, p2, v5

    const/4 v1, 0x0

    aget v7, v0, v1

    aget v9, v0, v2

    const-string v3, "msg.missing.semi"

    const-string v4, ""

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    goto :goto_1

    .line 4288
    :cond_1
    move-object v2, p0

    const-string v1, ""

    sub-int v3, p2, v5

    const-string v4, "msg.missing.semi"

    invoke-virtual {p0, v4, v1, v5, v3}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_1

    .line 4277
    .end local v0    # "linep":[I
    .end local v5    # "beg":I
    .end local v8    # "line":Ljava/lang/String;
    :cond_2
    move-object v2, p0

    .line 4291
    :goto_1
    return-void
.end method

.method private warnTrailingComma(ILjava/util/List;I)V
    .locals 2
    .param p1, "pos"    # I
    .param p3, "commaPos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;I)V"
        }
    .end annotation

    .line 4294
    .local p2, "elems":Ljava/util/List;, "Ljava/util/List<*>;"
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getWarnTrailingComma()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4296
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4297
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result p1

    .line 4299
    :cond_0
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/Parser;->lineBeginningFor(I)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4300
    const-string v0, "msg.extra.trailing.comma"

    sub-int v1, p3, p1

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;II)V

    .line 4302
    :cond_1
    return-void
.end method

.method private whileLoop()Lorg/mozilla/javascript/ast/WhileLoop;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1561
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x82

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1562
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1563
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1564
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/WhileLoop;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/WhileLoop;-><init>(I)V

    .line 1565
    .local v1, "pn":Lorg/mozilla/javascript/ast/WhileLoop;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/ast/WhileLoop;->setLineColumnNumber(II)V

    .line 1566
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1568
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 1569
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    iget-object v3, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/WhileLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1570
    iget v3, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v3, v0

    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, v0

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/ast/WhileLoop;->setParens(II)V

    .line 1571
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1572
    .local v3, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ast/WhileLoop;->setLength(I)V

    .line 1573
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1574
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/WhileLoop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1576
    .end local v2    # "data":Lorg/mozilla/javascript/Parser$ConditionData;
    .end local v3    # "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1577
    nop

    .line 1578
    return-object v1

    .line 1576
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1577
    throw v2
.end method

.method private withStatement()Lorg/mozilla/javascript/ast/WithStatement;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2026
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x88

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2027
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2029
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v0

    .line 2031
    .local v0, "withComment":Lorg/mozilla/javascript/ast/Comment;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v1

    .local v1, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v2

    .local v2, "column":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v3, "pos":I
    const/4 v4, -0x1

    .local v4, "lp":I
    const/4 v5, -0x1

    .line 2032
    .local v5, "rp":I
    const/16 v6, 0x60

    const-string v7, "msg.no.paren.with"

    const/4 v8, 0x1

    invoke-direct {p0, v6, v7, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2034
    :cond_1
    const/4 v6, 0x0

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 2036
    .local v6, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v7, 0x61

    const-string v9, "msg.no.paren.after.with"

    invoke-direct {p0, v7, v9, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2038
    :cond_2
    new-instance v7, Lorg/mozilla/javascript/ast/WithStatement;

    invoke-direct {v7, v3}, Lorg/mozilla/javascript/ast/WithStatement;-><init>(I)V

    .line 2039
    .local v7, "pn":Lorg/mozilla/javascript/ast/WithStatement;
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    .line 2040
    .local v8, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    sub-int/2addr v9, v3

    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ast/WithStatement;->setLength(I)V

    .line 2041
    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/ast/WithStatement;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2042
    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ast/WithStatement;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2043
    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/WithStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2044
    invoke-virtual {v7, v4, v5}, Lorg/mozilla/javascript/ast/WithStatement;->setParens(II)V

    .line 2045
    invoke-virtual {v7, v1, v2}, Lorg/mozilla/javascript/ast/WithStatement;->setLineColumnNumber(II)V

    .line 2046
    return-object v7
.end method

.method private xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;
    .locals 8
    .param p1, "atPos"    # I
    .param p2, "namespace"    # Lorg/mozilla/javascript/ast/Name;
    .param p3, "colonPos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3301
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "lb":I
    const/4 v1, -0x1

    .local v1, "rb":I
    const/4 v2, -0x1

    if-eq p1, v2, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 3302
    .local v2, "pos":I
    :goto_0
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 3303
    .local v3, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    .line 3304
    .local v4, "end":I
    const-string v5, "msg.no.bracket.index"

    const/4 v6, 0x1

    const/16 v7, 0x5d

    invoke-direct {p0, v7, v5, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3305
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3306
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3308
    :cond_1
    new-instance v5, Lorg/mozilla/javascript/ast/XmlElemRef;

    sub-int v6, v4, v2

    invoke-direct {v5, v2, v6}, Lorg/mozilla/javascript/ast/XmlElemRef;-><init>(II)V

    .line 3309
    .local v5, "ref":Lorg/mozilla/javascript/ast/XmlElemRef;
    invoke-virtual {v5, p2}, Lorg/mozilla/javascript/ast/XmlElemRef;->setNamespace(Lorg/mozilla/javascript/ast/Name;)V

    .line 3310
    invoke-virtual {v5, p3}, Lorg/mozilla/javascript/ast/XmlElemRef;->setColonPos(I)V

    .line 3311
    invoke-virtual {v5, p1}, Lorg/mozilla/javascript/ast/XmlElemRef;->setAtPos(I)V

    .line 3312
    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/XmlElemRef;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3313
    invoke-virtual {v5, v0, v1}, Lorg/mozilla/javascript/ast/XmlElemRef;->setBrackets(II)V

    .line 3314
    return-object v5
.end method

.method private xmlInitializer()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2841
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2842
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getFirstXMLToken()I

    move-result v1

    .line 2843
    .local v1, "tt":I
    const/16 v2, 0x9f

    const-string v3, "msg.syntax"

    if-eq v1, v2, :cond_1

    const/16 v2, 0xa2

    if-eq v1, v2, :cond_1

    .line 2844
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2845
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    .line 2848
    :cond_1
    new-instance v2, Lorg/mozilla/javascript/ast/XmlLiteral;

    invoke-direct {v2, v0}, Lorg/mozilla/javascript/ast/XmlLiteral;-><init>(I)V

    .line 2849
    .local v2, "pn":Lorg/mozilla/javascript/ast/XmlLiteral;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v4

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/mozilla/javascript/ast/XmlLiteral;->setLineColumnNumber(II)V

    .line 2852
    :goto_0
    sparse-switch v1, :sswitch_data_0

    .line 2873
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2874
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 2869
    :sswitch_0
    new-instance v3, Lorg/mozilla/javascript/ast/XmlString;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lorg/mozilla/javascript/ast/XmlString;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2870
    return-object v2

    .line 2854
    :sswitch_1
    new-instance v4, Lorg/mozilla/javascript/ast/XmlString;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lorg/mozilla/javascript/ast/XmlString;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2855
    const/16 v4, 0x5e

    const/4 v5, 0x1

    invoke-direct {p0, v4, v3, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2856
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2858
    .local v4, "beg":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    const/16 v7, 0x5f

    if-ne v6, v7, :cond_2

    .line 2859
    new-instance v6, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v8, v4

    invoke-direct {v6, v4, v8}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    goto :goto_1

    .line 2860
    :cond_2
    const/4 v6, 0x0

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    :goto_1
    nop

    .line 2861
    .local v6, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, v7, v3, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2862
    new-instance v5, Lorg/mozilla/javascript/ast/XmlExpression;

    invoke-direct {v5, v4, v6}, Lorg/mozilla/javascript/ast/XmlExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;)V

    .line 2863
    .local v5, "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->isXMLAttribute()Z

    move-result v7

    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/XmlExpression;->setIsXmlAttribute(Z)V

    .line 2864
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/XmlExpression;->setLength(I)V

    .line 2865
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2866
    nop

    .line 2851
    .end local v4    # "beg":I
    .end local v5    # "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    .end local v6    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getNextXMLToken()I

    move-result v1

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x9f -> :sswitch_1
        0xa2 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method addError(Ljava/lang/String;)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;

    .line 225
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v1}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLength()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;II)V

    .line 226
    return-void
.end method

.method addError(Ljava/lang/String;I)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "c"    # I

    .line 237
    int-to-char v0, p2

    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    .line 238
    .local v0, "messageArg":Ljava/lang/String;
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method addError(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 229
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 230
    return-void
.end method

.method addError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 233
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v1}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLength()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 234
    return-void
.end method

.method addError(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 242
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    .line 243
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 244
    .local v2, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_0

    .line 245
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v0, v2, v1, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 247
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 250
    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLineno()I

    move-result v4

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 251
    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLine()Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 252
    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getOffset()I

    move-result v6

    .line 247
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 254
    :goto_0
    return-void
.end method

.method addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 193
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v1}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLength()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 194
    return-void
.end method

.method addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 197
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 198
    :cond_0
    return-void
.end method

.method addWarning(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 205
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 206
    return-void
.end method

.method addWarning(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 201
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v1}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLength()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 202
    return-void
.end method

.method addWarning(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 209
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 210
    .local v1, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->reportWarningAsError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 212
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_1

    .line 213
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v0, v1, v2, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 215
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 218
    invoke-interface {v3}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLineno()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 219
    invoke-interface {v4}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLine()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 220
    invoke-interface {v5}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getOffset()I

    move-result v5

    .line 215
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 222
    :goto_0
    return-void
.end method

.method protected checkActivationName(Ljava/lang/String;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "token"    # I

    .line 4171
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4172
    return-void

    .line 4174
    :cond_0
    const/4 v0, 0x0

    .line 4175
    .local v0, "activation":Z
    const-string v1, "arguments"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 4178
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    .line 4180
    const/4 v0, 0x1

    goto :goto_0

    .line 4181
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getActivationNames()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 4182
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getActivationNames()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4183
    const/4 v0, 0x1

    goto :goto_0

    .line 4184
    :cond_2
    const-string v1, "length"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 4185
    const/16 v1, 0x21

    if-ne p2, v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0x78

    if-ne v1, v2, :cond_3

    .line 4187
    const/4 v0, 0x1

    .line 4190
    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    .line 4191
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 4193
    :cond_4
    return-void
.end method

.method protected checkMutableReference(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 4792
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v0

    .line 4793
    .local v0, "memberTypeFlags":I
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    .line 4794
    const-string v1, "msg.bad.assign.left"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4796
    :cond_0
    return-void
.end method

.method createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "type"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;

    .line 4374
    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .end local p1    # "type":I
    .end local p2    # "left":Lorg/mozilla/javascript/Node;
    .end local p3    # "right":Lorg/mozilla/javascript/Node;
    .end local p4    # "transformer":Lorg/mozilla/javascript/Parser$Transformer;
    .local v1, "type":I
    .local v2, "left":Lorg/mozilla/javascript/Node;
    .local v3, "right":Lorg/mozilla/javascript/Node;
    .local v5, "transformer":Lorg/mozilla/javascript/Parser$Transformer;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object p1

    return-object p1
.end method

.method createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "type"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4378
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .end local p1    # "type":I
    .end local p2    # "left":Lorg/mozilla/javascript/Node;
    .end local p3    # "right":Lorg/mozilla/javascript/Node;
    .end local p4    # "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    .local v1, "type":I
    .local v2, "left":Lorg/mozilla/javascript/Node;
    .local v3, "right":Lorg/mozilla/javascript/Node;
    .local v4, "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object p1

    return-object p1
.end method

.method createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "type"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p5, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;

    .line 4364
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v5

    .line 4365
    .local v5, "tempName":Ljava/lang/String;
    nop

    .line 4366
    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    move-object v7, p5

    .end local p1    # "type":I
    .end local p2    # "left":Lorg/mozilla/javascript/Node;
    .end local p3    # "right":Lorg/mozilla/javascript/Node;
    .end local p4    # "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    .end local p5    # "transformer":Lorg/mozilla/javascript/Parser$Transformer;
    .local v2, "type":I
    .local v3, "left":Lorg/mozilla/javascript/Node;
    .local v4, "right":Lorg/mozilla/javascript/Node;
    .local v6, "defaultValue":Lorg/mozilla/javascript/ast/AstNode;
    .local v7, "transformer":Lorg/mozilla/javascript/Parser$Transformer;
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object p1

    .line 4368
    .local p1, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object p2

    .line 4369
    .local p2, "comma":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object p3

    invoke-virtual {p2, p3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4370
    return-object p1
.end method

.method protected createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "type"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "child"    # Lorg/mozilla/javascript/Node;

    .line 4681
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 4682
    .local v0, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4683
    if-eqz p3, :cond_0

    invoke-virtual {v0, p3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4684
    :cond_0
    return-object v0
.end method

.method protected createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 4676
    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 4677
    invoke-static {v0, p1}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method protected createNumber(D)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "number"    # D

    .line 4688
    invoke-static {p1, p2}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .locals 1
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 4349
    new-instance v0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    return-object v0
.end method

.method protected createScopeNode(III)Lorg/mozilla/javascript/ast/Scope;
    .locals 1
    .param p1, "token"    # I
    .param p2, "lineno"    # I
    .param p3, "column"    # I

    .line 4700
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/Scope;-><init>()V

    .line 4701
    .local v0, "scope":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Scope;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4702
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/javascript/ast/Scope;->setLineColumnNumber(II)V

    .line 4703
    return-object v0
.end method

.method defineSymbol(ILjava/lang/String;)V
    .locals 1
    .param p1, "declType"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 2406
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 2407
    return-void
.end method

.method defineSymbol(ILjava/lang/String;Z)V
    .locals 8
    .param p1, "declType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "ignoreNotInBlock"    # Z

    .line 2410
    if-nez p2, :cond_1

    .line 2411
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2412
    return-void

    .line 2414
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2416
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 2417
    .local v0, "definingScope":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v0, :cond_2

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/Scope;->getSymbol(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Symbol;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 2418
    .local v1, "symbol":Lorg/mozilla/javascript/ast/Symbol;
    :goto_0
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Symbol;->getDeclType()I

    move-result v2

    goto :goto_1

    :cond_3
    const/4 v2, -0x1

    .line 2419
    .local v2, "symDeclType":I
    :goto_1
    const-string v3, "msg.var.redecl"

    const/16 v4, 0x87

    if-eqz v1, :cond_9

    const/16 v5, 0xa7

    const/16 v6, 0xa8

    if-eq v2, v6, :cond_4

    if-eq p1, v6, :cond_4

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v0, v7, :cond_9

    if-ne v2, v5, :cond_9

    .line 2423
    :cond_4
    nop

    .line 2424
    if-ne v2, v6, :cond_5

    .line 2425
    const-string v3, "msg.const.redecl"

    goto :goto_2

    .line 2426
    :cond_5
    if-ne v2, v5, :cond_6

    .line 2427
    const-string v3, "msg.let.redecl"

    goto :goto_2

    .line 2428
    :cond_6
    if-ne v2, v4, :cond_7

    .line 2429
    goto :goto_2

    .line 2430
    :cond_7
    const/16 v3, 0x7a

    if-ne v2, v3, :cond_8

    .line 2431
    const-string v3, "msg.fn.redecl"

    goto :goto_2

    .line 2432
    :cond_8
    const-string v3, "msg.parm.redecl"

    .line 2423
    :goto_2
    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2434
    return-void

    .line 2436
    :cond_9
    sparse-switch p1, :sswitch_data_0

    .line 2469
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 2438
    :sswitch_0
    if-nez p3, :cond_b

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 2439
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Scope;->getType()I

    move-result v3

    const/16 v4, 0x7d

    if-eq v3, v4, :cond_a

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    instance-of v3, v3, Lorg/mozilla/javascript/ast/Loop;

    if-eqz v3, :cond_b

    .line 2440
    :cond_a
    const-string v3, "msg.let.decl.not.in.block"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2441
    return-void

    .line 2443
    :cond_b
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/Scope;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2444
    return-void

    .line 2449
    :sswitch_1
    if-eqz v1, :cond_d

    .line 2450
    if-ne v2, v4, :cond_c

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 2451
    :cond_c
    const/16 v3, 0x60

    if-ne v2, v3, :cond_e

    .line 2452
    const-string v3, "msg.var.hides.arg"

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 2455
    :cond_d
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2457
    :cond_e
    :goto_3
    return-void

    .line 2460
    :sswitch_2
    if-eqz v1, :cond_f

    .line 2463
    const-string v3, "msg.dup.parms"

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;)V

    .line 2465
    :cond_f
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2466
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x60 -> :sswitch_2
        0x7a -> :sswitch_1
        0x87 -> :sswitch_1
        0xa7 -> :sswitch_0
        0xa8 -> :sswitch_1
    .end sparse-switch
.end method

.method destructuringArray(Lorg/mozilla/javascript/ast/ArrayLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Z
    .locals 14
    .param p1, "array"    # Lorg/mozilla/javascript/ast/ArrayLiteral;
    .param p2, "variableType"    # I
    .param p3, "tempName"    # Ljava/lang/String;
    .param p4, "parent"    # Lorg/mozilla/javascript/Node;
    .param p6, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p7, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ArrayLiteral;",
            "I",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/javascript/ast/AstNode;",
            "Lorg/mozilla/javascript/Parser$Transformer;",
            ")Z"
        }
    .end annotation

    .line 4447
    .local p5, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move/from16 v1, p2

    const/4 v0, 0x1

    .line 4448
    .local v0, "empty":Z
    const/16 v2, 0xa8

    if-ne v1, v2, :cond_0

    const/16 v2, 0xa9

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    move v6, v2

    .line 4449
    .local v6, "setOp":I
    const/4 v2, 0x0

    .line 4450
    .local v2, "index":I
    const/4 v3, 0x0

    .line 4451
    .local v3, "defaultValuesSetup":Z
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getElements()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v0

    move v10, v2

    move v0, v3

    .end local v2    # "index":I
    .end local v3    # "defaultValuesSetup":Z
    .local v0, "defaultValuesSetup":Z
    .local v9, "empty":Z
    .local v10, "index":I
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lorg/mozilla/javascript/ast/AstNode;

    .line 4452
    .local v11, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2

    const/16 v3, 0x8d

    if-ne v2, v3, :cond_1

    .line 4453
    add-int/lit8 v10, v10, 0x1

    .line 4454
    goto :goto_1

    .line 4456
    :cond_1
    new-instance v3, Lorg/mozilla/javascript/Node;

    move-object/from16 v2, p3

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    int-to-double v12, v10

    invoke-virtual {p0, v12, v13}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v5

    const/16 v7, 0x27

    invoke-direct {v3, v7, v4, v5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v12, v3

    .line 4458
    .local v12, "rightElem":Lorg/mozilla/javascript/Node;
    if-eqz p6, :cond_2

    if-nez v0, :cond_2

    .line 4459
    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v7, p7

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/javascript/Parser;->setupDefaultValues(Ljava/lang/String;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ILorg/mozilla/javascript/Parser$Transformer;)V

    .line 4460
    const/4 v0, 0x1

    move v13, v0

    goto :goto_2

    .line 4458
    :cond_2
    move-object/from16 v4, p4

    .line 4463
    move v13, v0

    .end local v0    # "defaultValuesSetup":Z
    .local v13, "defaultValuesSetup":Z
    :goto_2
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v3, 0x2c

    if-ne v0, v3, :cond_4

    .line 4465
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v0

    .line 4466
    .local v0, "name":Ljava/lang/String;
    new-instance v3, Lorg/mozilla/javascript/Node;

    .line 4467
    const/16 v5, 0x36

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v0, v7}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-direct {v3, v6, v5, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4466
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4468
    const/4 v3, -0x1

    if-eq v1, v3, :cond_3

    .line 4469
    const/4 v3, 0x1

    invoke-virtual {p0, v1, v0, v3}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 4470
    move-object/from16 v3, p5

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 4468
    :cond_3
    move-object/from16 v3, p5

    .line 4472
    .end local v0    # "name":Ljava/lang/String;
    :goto_3
    move-object v7, v4

    move-object v2, v11

    move-object v3, v12

    move v12, v6

    goto :goto_4

    :cond_4
    move-object/from16 v3, p5

    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v5, 0x63

    if-ne v0, v5, :cond_5

    .line 4474
    move-object v4, v11

    check-cast v4, Lorg/mozilla/javascript/ast/Assignment;

    move-object v0, p0

    move-object/from16 v2, p4

    move-object/from16 v7, p7

    move-object v5, v12

    .end local v12    # "rightElem":Lorg/mozilla/javascript/Node;
    .local v5, "rightElem":Lorg/mozilla/javascript/Node;
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/javascript/Parser;->processDestructuringDefaults(ILorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/Node;ILorg/mozilla/javascript/Parser$Transformer;)V

    move-object v7, v2

    move v12, v6

    move-object v3, v5

    move-object v2, v11

    .end local v5    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v6    # "setOp":I
    .local v3, "rightElem":Lorg/mozilla/javascript/Node;
    .local v12, "setOp":I
    goto :goto_4

    .line 4483
    .end local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v6    # "setOp":I
    .local v12, "rightElem":Lorg/mozilla/javascript/Node;
    :cond_5
    move-object v7, v4

    move-object v3, v12

    move v12, v6

    .end local v6    # "setOp":I
    .restart local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    .local v12, "setOp":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4488
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v4

    .line 4484
    const/4 v5, 0x0

    move-object v0, p0

    move/from16 v1, p2

    move-object/from16 v6, p7

    move-object v2, v11

    .end local v11    # "n":Lorg/mozilla/javascript/ast/AstNode;
    .local v2, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 4483
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4492
    :goto_4
    add-int/lit8 v10, v10, 0x1

    .line 4493
    const/4 v9, 0x0

    .line 4494
    .end local v2    # "n":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    move/from16 v1, p2

    move v6, v12

    move v0, v13

    goto/16 :goto_1

    .line 4495
    .end local v12    # "setOp":I
    .end local v13    # "defaultValuesSetup":Z
    .local v0, "defaultValuesSetup":Z
    .restart local v6    # "setOp":I
    :cond_6
    return v9
.end method

.method destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p1, "variableType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "tempName"    # Ljava/lang/String;
    .param p5, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p6, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;

    .line 4388
    move-object v4, p4

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v0

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v2

    const/16 v3, 0xac

    invoke-virtual {p0, v3, v0, v2}, Lorg/mozilla/javascript/Parser;->createScopeNode(III)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v9

    .line 4389
    .local v9, "result":Lorg/mozilla/javascript/ast/Scope;
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x2c

    invoke-virtual {p0, v2, p4, p3}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    const/16 v3, 0xa7

    invoke-direct {v0, v3, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/ast/Scope;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 4391
    :try_start_0
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 4392
    const/4 v0, 0x1

    invoke-virtual {p0, v3, p4, v0}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4394
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 4395
    nop

    .line 4396
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v0, 0x62

    invoke-direct {v5, v0}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 4397
    .local v5, "comma":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v5}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4398
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 4399
    .local v6, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    .line 4400
    .local v0, "empty":Z
    instance-of v2, p2, Lorg/mozilla/javascript/ast/ArrayLiteral;

    if-eqz v2, :cond_0

    .line 4401
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/ast/ArrayLiteral;

    .line 4402
    move-object v1, p0

    move v3, p1

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/javascript/Parser;->destructuringArray(Lorg/mozilla/javascript/ast/ArrayLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Z

    move-result v0

    move-object v4, p4

    goto :goto_2

    .line 4410
    :cond_0
    instance-of v1, p2, Lorg/mozilla/javascript/ast/ObjectLiteral;

    if-eqz v1, :cond_1

    .line 4411
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/ast/ObjectLiteral;

    .line 4412
    move-object v1, p0

    move v3, p1

    move-object v4, p4

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/javascript/Parser;->destructuringObject(Lorg/mozilla/javascript/ast/ObjectLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Z

    move-result v0

    goto :goto_2

    .line 4420
    :cond_1
    move-object v4, p4

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x21

    const-string v7, "msg.bad.assign.left"

    if-eq v2, v3, :cond_3

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x27

    if-ne v2, v3, :cond_2

    goto :goto_0

    .line 4429
    :cond_2
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    move-object/from16 v8, p6

    goto :goto_2

    .line 4421
    :cond_3
    :goto_0
    sparse-switch p1, :sswitch_data_0

    goto :goto_1

    .line 4425
    :sswitch_0
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4427
    :goto_1
    invoke-virtual {p0, p4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    move-object/from16 v8, p6

    invoke-virtual {p0, p2, v2, v8}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {v5, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4431
    :goto_2
    if-eqz v0, :cond_4

    .line 4433
    const-wide/16 v2, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {v5, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4435
    :cond_4
    const/16 v2, 0x16

    invoke-virtual {v9, v2, v6}, Lorg/mozilla/javascript/ast/Scope;->putProp(ILjava/lang/Object;)V

    .line 4436
    return-object v9

    .line 4394
    .end local v0    # "empty":Z
    .end local v5    # "comma":Lorg/mozilla/javascript/Node;
    .end local v6    # "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    move-object/from16 v8, p6

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 4395
    throw v0

    :sswitch_data_0
    .sparse-switch
        0x87 -> :sswitch_0
        0xa7 -> :sswitch_0
        0xa8 -> :sswitch_0
    .end sparse-switch
.end method

.method destructuringObject(Lorg/mozilla/javascript/ast/ObjectLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Z
    .locals 18
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ObjectLiteral;
    .param p2, "variableType"    # I
    .param p3, "tempName"    # Ljava/lang/String;
    .param p4, "parent"    # Lorg/mozilla/javascript/Node;
    .param p6, "defaultValue"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p7, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ObjectLiteral;",
            "I",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/javascript/ast/AstNode;",
            "Lorg/mozilla/javascript/Parser$Transformer;",
            ")Z"
        }
    .end annotation

    .line 4604
    .local p5, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v6, p2

    move-object/from16 v1, p3

    const/4 v2, 0x1

    .line 4605
    .local v2, "empty":Z
    const/16 v3, 0xa8

    if-ne v6, v3, :cond_0

    const/16 v3, 0xa9

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    move v4, v3

    .line 4606
    .local v4, "setOp":I
    const/4 v3, 0x0

    .line 4608
    .local v3, "defaultValuesSetup":Z
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getElements()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v2

    move v7, v3

    .end local v2    # "empty":Z
    .end local v3    # "defaultValuesSetup":Z
    .local v7, "defaultValuesSetup":Z
    .local v9, "empty":Z
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/ast/ObjectProperty;

    .line 4609
    .local v10, "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    const/4 v2, 0x0

    .local v2, "lineno":I
    const/4 v3, 0x0

    .line 4613
    .local v3, "column":I
    iget-object v5, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v5, :cond_1

    .line 4614
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->lineNumber()I

    move-result v2

    .line 4615
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->columnNumber()I

    move-result v3

    move v11, v2

    move v12, v3

    goto :goto_2

    .line 4613
    :cond_1
    move v11, v2

    move v12, v3

    .line 4617
    .end local v2    # "lineno":I
    .end local v3    # "column":I
    .local v11, "lineno":I
    .local v12, "column":I
    :goto_2
    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v13

    .line 4619
    .local v13, "id":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v2, 0x0

    .line 4620
    .local v2, "rightElem":Lorg/mozilla/javascript/Node;
    instance-of v3, v13, Lorg/mozilla/javascript/ast/Name;

    const/16 v5, 0x21

    if-eqz v3, :cond_2

    .line 4621
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 4622
    .local v3, "s":Lorg/mozilla/javascript/Node;
    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v15

    invoke-direct {v14, v5, v15, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4623
    .end local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v3    # "s":Lorg/mozilla/javascript/Node;
    .local v14, "rightElem":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .end local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    :cond_2
    instance-of v3, v13, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v3, :cond_3

    .line 4624
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 4625
    .restart local v3    # "s":Lorg/mozilla/javascript/Node;
    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v15

    invoke-direct {v14, v5, v15, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4626
    .end local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v3    # "s":Lorg/mozilla/javascript/Node;
    .restart local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .end local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    :cond_3
    instance-of v3, v13, Lorg/mozilla/javascript/ast/NumberLiteral;

    if-eqz v3, :cond_8

    .line 4627
    move-object v3, v13

    check-cast v3, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v14

    double-to-int v3, v14

    int-to-double v14, v3

    invoke-virtual {v0, v14, v15}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 4628
    .restart local v3    # "s":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v14, 0x27

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v15

    invoke-direct {v5, v14, v15, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v14, v5

    .line 4629
    .end local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v3    # "s":Lorg/mozilla/javascript/Node;
    .restart local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    nop

    .line 4636
    :goto_3
    invoke-virtual {v14, v11, v12}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 4637
    if-eqz p6, :cond_4

    if-nez v7, :cond_4

    .line 4638
    move-object/from16 v2, p4

    move-object/from16 v3, p6

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/Parser;->setupDefaultValues(Ljava/lang/String;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ILorg/mozilla/javascript/Parser$Transformer;)V

    .line 4639
    const/4 v1, 0x1

    move v15, v1

    .end local v7    # "defaultValuesSetup":Z
    .local v1, "defaultValuesSetup":Z
    goto :goto_4

    .line 4637
    .end local v1    # "defaultValuesSetup":Z
    .restart local v7    # "defaultValuesSetup":Z
    :cond_4
    move-object/from16 v2, p4

    .line 4642
    move v15, v7

    .end local v7    # "defaultValuesSetup":Z
    .local v15, "defaultValuesSetup":Z
    :goto_4
    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/ObjectProperty;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v16

    .line 4643
    .local v16, "value":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual/range {v16 .. v16}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    const/16 v3, 0x2c

    if-ne v1, v3, :cond_6

    .line 4644
    move-object/from16 v1, v16

    check-cast v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 4645
    .local v1, "name":Ljava/lang/String;
    new-instance v3, Lorg/mozilla/javascript/Node;

    .line 4646
    const/16 v5, 0x36

    const/4 v7, 0x0

    invoke-virtual {v0, v5, v1, v7}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-direct {v3, v4, v5, v14}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4645
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4647
    const/4 v3, -0x1

    if-eq v6, v3, :cond_5

    .line 4648
    const/4 v3, 0x1

    invoke-virtual {v0, v6, v1, v3}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 4649
    move-object/from16 v3, p5

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 4647
    :cond_5
    move-object/from16 v3, p5

    .line 4651
    .end local v1    # "name":Ljava/lang/String;
    :goto_5
    move/from16 v17, v4

    move-object v3, v14

    move-object v14, v2

    move-object/from16 v2, v16

    goto :goto_6

    :cond_6
    move-object/from16 v3, p5

    invoke-virtual/range {v16 .. v16}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    const/16 v5, 0x63

    if-ne v1, v5, :cond_7

    .line 4652
    move v6, v4

    .end local v4    # "setOp":I
    .local v6, "setOp":I
    move-object/from16 v4, v16

    check-cast v4, Lorg/mozilla/javascript/ast/Assignment;

    move/from16 v1, p2

    move-object/from16 v7, p7

    move-object v5, v14

    .end local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    .local v5, "rightElem":Lorg/mozilla/javascript/Node;
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/javascript/Parser;->processDestructuringDefaults(ILorg/mozilla/javascript/Node;Ljava/util/List;Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/Node;ILorg/mozilla/javascript/Parser$Transformer;)V

    move-object v14, v2

    move/from16 v17, v6

    move-object v3, v5

    move-object/from16 v2, v16

    .end local v5    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v6    # "setOp":I
    .local v3, "rightElem":Lorg/mozilla/javascript/Node;
    .local v17, "setOp":I
    goto :goto_6

    .line 4661
    .end local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v17    # "setOp":I
    .restart local v4    # "setOp":I
    .restart local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    :cond_7
    move/from16 v17, v4

    move-object v3, v14

    move-object v14, v2

    .end local v4    # "setOp":I
    .end local v14    # "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v17    # "setOp":I
    iget-object v1, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4666
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v4

    .line 4662
    const/4 v5, 0x0

    move/from16 v1, p2

    move-object/from16 v6, p7

    move-object/from16 v2, v16

    .end local v16    # "value":Lorg/mozilla/javascript/ast/AstNode;
    .local v2, "value":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 4661
    invoke-virtual {v14, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4670
    :goto_6
    const/4 v9, 0x0

    .line 4671
    .end local v2    # "value":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v10    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v11    # "lineno":I
    .end local v12    # "column":I
    .end local v13    # "id":Lorg/mozilla/javascript/ast/AstNode;
    move/from16 v6, p2

    move-object/from16 v1, p3

    move v7, v15

    move/from16 v4, v17

    goto/16 :goto_1

    .line 4629
    .end local v15    # "defaultValuesSetup":Z
    .end local v17    # "setOp":I
    .local v2, "rightElem":Lorg/mozilla/javascript/Node;
    .restart local v4    # "setOp":I
    .restart local v7    # "defaultValuesSetup":Z
    .restart local v10    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .restart local v11    # "lineno":I
    .restart local v12    # "column":I
    .restart local v13    # "id":Lorg/mozilla/javascript/ast/AstNode;
    :cond_8
    move-object/from16 v14, p4

    move/from16 v17, v4

    .end local v4    # "setOp":I
    .restart local v17    # "setOp":I
    instance-of v1, v13, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    if-eqz v1, :cond_9

    .line 4630
    const-string v1, "msg.bad.computed.property.in.destruct"

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4631
    const/4 v1, 0x0

    return v1

    .line 4633
    :cond_9
    invoke-direct {v0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 4672
    .end local v2    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v10    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v11    # "lineno":I
    .end local v12    # "column":I
    .end local v13    # "id":Lorg/mozilla/javascript/ast/AstNode;
    .end local v17    # "setOp":I
    .restart local v4    # "setOp":I
    :cond_a
    return v9
.end method

.method public eof()Z
    .locals 1

    .line 482
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->eof()Z

    move-result v0

    return v0
.end method

.method public inUseStrictDirective()Z
    .locals 1

    .line 4830
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    return v0
.end method

.method insideFunctionBody()Z
    .locals 1

    .line 486
    iget v0, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method insideFunctionParams()Z
    .locals 1

    .line 490
    iget v0, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunctionParams:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method lookupMessage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;

    .line 305
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 309
    if-nez p2, :cond_0

    .line 310
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 311
    :cond_0
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 309
    :goto_0
    return-object v0
.end method

.method markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4807
    instance-of v0, p1, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-eqz v0, :cond_0

    .line 4808
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DestructuringForm;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/ast/DestructuringForm;->setIsDestructuring(Z)V

    goto :goto_0

    .line 4809
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_1

    .line 4810
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4812
    :cond_1
    :goto_0
    return-void
.end method

.method public parse(Ljava/io/Reader;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;
    .locals 3
    .param p1, "sourceReader"    # Ljava/io/Reader;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "lineno"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 582
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    if-nez v0, :cond_1

    .line 583
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 584
    invoke-static {p1}, Lorg/mozilla/javascript/Kit;->readReader(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v0

    return-object v0

    .line 587
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    .line 588
    new-instance v1, Lorg/mozilla/javascript/TokenStream;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2, p3}, Lorg/mozilla/javascript/TokenStream;-><init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 589
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parse()Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 591
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 589
    return-object v1

    .line 591
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 592
    throw v1

    .line 582
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "parser reused"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;
    .locals 3
    .param p1, "sourceString"    # Ljava/lang/String;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "lineno"    # I

    .line 557
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    if-nez v0, :cond_1

    .line 558
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    .line 559
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 560
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    .line 562
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/TokenStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p3}, Lorg/mozilla/javascript/TokenStream;-><init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 564
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parse()Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 569
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 564
    return-object v1

    .line 569
    :catchall_0
    move-exception v1

    goto :goto_0

    .line 565
    :catch_0
    move-exception v1

    .line 567
    .local v1, "iox":Ljava/io/IOException;
    :try_start_1
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    .end local p1    # "sourceString":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "lineno":I
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 569
    .end local v1    # "iox":Ljava/io/IOException;
    .restart local p1    # "sourceString":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "lineno":I
    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 570
    throw v1

    .line 557
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "parser reused"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method popScope()V
    .locals 1

    .line 506
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 507
    return-void
.end method

.method pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/ast/Scope;

    .line 494
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 497
    .local v0, "parent":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v0, :cond_0

    .line 498
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-eq v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_0

    .line 500
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/Scope;->addChildScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 502
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 503
    return-void
.end method

.method protected removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4800
    nop

    :goto_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_0

    .line 4801
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p1

    goto :goto_0

    .line 4803
    :cond_0
    return-object p1
.end method

.method reportError(Ljava/lang/String;)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;

    .line 315
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    return-void
.end method

.method reportError(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 323
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 324
    return-void
.end method

.method reportError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 319
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v0}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    invoke-interface {v1}, Lorg/mozilla/javascript/Parser$CurrentPositionReporter;->getLength()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 320
    return-void
.end method

.method reportError(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 327
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 329
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->recoverFromErrors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 332
    return-void

    .line 330
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/Parser$ParserException;

    invoke-direct {v0}, Lorg/mozilla/javascript/Parser$ParserException;-><init>()V

    throw v0
.end method

.method public reportErrorsIfExists(I)V
    .locals 8
    .param p1, "baseLineno"    # I

    .line 4834
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    if-eqz v0, :cond_1

    .line 4835
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 4836
    .local v0, "msg":Ljava/lang/String;
    const-string v1, "msg.got.syntax.errors"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 4837
    .end local v0    # "msg":Ljava/lang/String;
    .local v3, "msg":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    move v5, p1

    goto :goto_0

    .line 4838
    :cond_0
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v5, p1

    .end local p1    # "baseLineno":I
    .local v5, "baseLineno":I
    invoke-interface/range {v2 .. v7}, Lorg/mozilla/javascript/ErrorReporter;->runtimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object p1

    throw p1

    .line 4834
    .end local v3    # "msg":Ljava/lang/String;
    .end local v5    # "baseLineno":I
    .restart local p1    # "baseLineno":I
    :cond_1
    move v5, p1

    .line 4840
    .end local p1    # "baseLineno":I
    .restart local v5    # "baseLineno":I
    :goto_0
    return-void
.end method

.method public setDefaultUseStrictDirective(Z)V
    .locals 0
    .param p1, "useStrict"    # Z

    .line 4826
    iput-boolean p1, p0, Lorg/mozilla/javascript/Parser;->defaultUseStrictDirective:Z

    .line 4827
    return-void
.end method

.method protected setIsGenerator()V
    .locals 1

    .line 4209
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4210
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsGenerator()V

    .line 4212
    :cond_0
    return-void
.end method

.method protected setRequiresActivation()V
    .locals 1

    .line 4196
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunctionBody()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4197
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 4199
    :cond_0
    return-void
.end method

.method public setSourceURI(Ljava/lang/String;)V
    .locals 0
    .param p1, "sourceURI"    # Ljava/lang/String;

    .line 4843
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    .line 4844
    return-void
.end method

.method protected simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "right"    # Lorg/mozilla/javascript/Node;

    .line 4728
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method protected simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "right"    # Lorg/mozilla/javascript/Node;
    .param p3, "transformer"    # Lorg/mozilla/javascript/Parser$Transformer;

    .line 4732
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 4733
    .local v0, "nodeType":I
    sparse-switch v0, :sswitch_data_0

    .line 4788
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 4782
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 4783
    .local v1, "ref":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->checkMutableReference(Lorg/mozilla/javascript/Node;)V

    .line 4784
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x4a

    invoke-direct {v2, v3, v1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v2

    .line 4735
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :sswitch_1
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 4736
    .local v1, "name":Ljava/lang/String;
    iget-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v2, :cond_1

    const-string v2, "eval"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "arguments"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4737
    :cond_0
    const-string v2, "msg.bad.id.strict"

    invoke-virtual {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 4739
    :cond_1
    const/16 v2, 0x36

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4740
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x8

    invoke-direct {v2, v3, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v2

    .line 4750
    .end local v1    # "name":Ljava/lang/String;
    :sswitch_2
    instance-of v1, p1, Lorg/mozilla/javascript/ast/PropertyGet;

    if-eqz v1, :cond_3

    .line 4751
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/PropertyGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 4752
    .local v1, "target":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz p3, :cond_2

    invoke-interface {p3, v1}, Lorg/mozilla/javascript/Parser$Transformer;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v1

    .line 4753
    .local v2, "obj":Lorg/mozilla/javascript/Node;
    :goto_0
    move-object v3, p1

    check-cast v3, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 4754
    .local v1, "id":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .end local v1    # "id":Lorg/mozilla/javascript/Node;
    .end local v2    # "obj":Lorg/mozilla/javascript/Node;
    :cond_3
    instance-of v1, p1, Lorg/mozilla/javascript/ast/ElementGet;

    if-eqz v1, :cond_6

    .line 4755
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ElementGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 4756
    .local v1, "target":Lorg/mozilla/javascript/ast/AstNode;
    move-object v2, p1

    check-cast v2, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ElementGet;->getElement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 4757
    .local v2, "elem":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz p3, :cond_4

    invoke-interface {p3, v1}, Lorg/mozilla/javascript/Parser$Transformer;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    goto :goto_1

    :cond_4
    move-object v3, v1

    .line 4758
    .local v3, "obj":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz p3, :cond_5

    invoke-interface {p3, v2}, Lorg/mozilla/javascript/Parser$Transformer;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    goto :goto_2

    :cond_5
    move-object v4, v2

    :goto_2
    move-object v1, v4

    .line 4759
    .end local v2    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    .local v1, "id":Lorg/mozilla/javascript/Node;
    move-object v2, v3

    goto :goto_3

    .line 4761
    .end local v1    # "id":Lorg/mozilla/javascript/Node;
    .end local v3    # "obj":Lorg/mozilla/javascript/Node;
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 4762
    .local v2, "obj":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 4765
    .restart local v1    # "id":Lorg/mozilla/javascript/Node;
    :goto_3
    const/16 v3, 0x21

    if-ne v0, v3, :cond_7

    .line 4766
    const/16 v3, 0x25

    .line 4774
    .local v3, "type":I
    const/16 v4, 0x2e

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto :goto_4

    .line 4776
    .end local v3    # "type":I
    :cond_7
    const/16 v3, 0x29

    .line 4778
    .restart local v3    # "type":I
    :goto_4
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3, v2, v1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v4

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_2
        0x27 -> :sswitch_2
        0x2c -> :sswitch_1
        0x49 -> :sswitch_0
    .end sparse-switch
.end method
