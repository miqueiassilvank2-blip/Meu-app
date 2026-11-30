.class public Lorg/mozilla/javascript/Parser$PerFunctionVariables;
.super Ljava/lang/Object;
.source "Parser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/Parser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PerFunctionVariables"
.end annotation


# instance fields
.field private savedCurrentScope:Lorg/mozilla/javascript/ast/Scope;

.field private savedCurrentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

.field private savedEndFlags:I

.field private savedInForInit:Z

.field private savedLabelSet:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/ast/LabeledStatement;",
            ">;"
        }
    .end annotation
.end field

.field private savedLoopAndSwitchSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Jump;",
            ">;"
        }
    .end annotation
.end field

.field private savedLoopSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Loop;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/mozilla/javascript/Parser;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V
    .locals 2
    .param p1, "this$0"    # Lorg/mozilla/javascript/Parser;
    .param p2, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 4314
    iput-object p1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4315
    iget-object v0, p1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedCurrentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4316
    iput-object p2, p1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4318
    iget-object v0, p1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    iput-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedCurrentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 4319
    iput-object p2, p1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 4321
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fgetlabelSet(Lorg/mozilla/javascript/Parser;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLabelSet:Ljava/util/Map;

    .line 4322
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputlabelSet(Lorg/mozilla/javascript/Parser;Ljava/util/Map;)V

    .line 4324
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fgetloopSet(Lorg/mozilla/javascript/Parser;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLoopSet:Ljava/util/List;

    .line 4325
    invoke-static {p1, v0}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputloopSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V

    .line 4327
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fgetloopAndSwitchSet(Lorg/mozilla/javascript/Parser;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLoopAndSwitchSet:Ljava/util/List;

    .line 4328
    invoke-static {p1, v0}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputloopAndSwitchSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V

    .line 4330
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fgetendFlags(Lorg/mozilla/javascript/Parser;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedEndFlags:I

    .line 4331
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputendFlags(Lorg/mozilla/javascript/Parser;I)V

    .line 4333
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fgetinForInit(Lorg/mozilla/javascript/Parser;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedInForInit:Z

    .line 4334
    invoke-static {p1, v0}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputinForInit(Lorg/mozilla/javascript/Parser;Z)V

    .line 4335
    return-void
.end method


# virtual methods
.method restore()V
    .locals 2

    .line 4338
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedCurrentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v1, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4339
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedCurrentScope:Lorg/mozilla/javascript/ast/Scope;

    iput-object v1, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 4340
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLabelSet:Ljava/util/Map;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputlabelSet(Lorg/mozilla/javascript/Parser;Ljava/util/Map;)V

    .line 4341
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLoopSet:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputloopSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V

    .line 4342
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedLoopAndSwitchSet:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputloopAndSwitchSet(Lorg/mozilla/javascript/Parser;Ljava/util/List;)V

    .line 4343
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedEndFlags:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputendFlags(Lorg/mozilla/javascript/Parser;I)V

    .line 4344
    iget-object v0, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->this$0:Lorg/mozilla/javascript/Parser;

    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->savedInForInit:Z

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Parser;->-$$Nest$fputinForInit(Lorg/mozilla/javascript/Parser;Z)V

    .line 4345
    return-void
.end method
