.class Lorg/jsoup/select/StructuralEvaluator$Has;
.super Lorg/jsoup/select/StructuralEvaluator;
.source "StructuralEvaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/select/StructuralEvaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Has"
.end annotation


# static fields
.field static final NodeIterPool:Lorg/jsoup/internal/SoftPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jsoup/internal/SoftPool<",
            "Lorg/jsoup/nodes/NodeIterator<",
            "Lorg/jsoup/nodes/Node;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final checkSiblings:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 76
    new-instance v0, Lorg/jsoup/internal/SoftPool;

    new-instance v1, Lorg/jsoup/select/StructuralEvaluator$Has$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jsoup/select/StructuralEvaluator$Has$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Lorg/jsoup/internal/SoftPool;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Lorg/jsoup/select/StructuralEvaluator$Has;->NodeIterPool:Lorg/jsoup/internal/SoftPool;

    return-void
.end method

.method public constructor <init>(Lorg/jsoup/select/Evaluator;)V
    .locals 1
    .param p1, "evaluator"    # Lorg/jsoup/select/Evaluator;

    .line 83
    invoke-direct {p0, p1}, Lorg/jsoup/select/StructuralEvaluator;-><init>(Lorg/jsoup/select/Evaluator;)V

    .line 84
    invoke-static {p1}, Lorg/jsoup/select/StructuralEvaluator$Has;->evalWantsSiblings(Lorg/jsoup/select/Evaluator;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->checkSiblings:Z

    .line 85
    return-void
.end method

.method private static evalWantsSiblings(Lorg/jsoup/select/Evaluator;)Z
    .locals 4
    .param p0, "eval"    # Lorg/jsoup/select/Evaluator;

    .line 119
    instance-of v0, p0, Lorg/jsoup/select/CombiningEvaluator;

    if-eqz v0, :cond_2

    .line 120
    move-object v0, p0

    check-cast v0, Lorg/jsoup/select/CombiningEvaluator;

    .line 121
    .local v0, "ce":Lorg/jsoup/select/CombiningEvaluator;
    iget-object v1, v0, Lorg/jsoup/select/CombiningEvaluator;->evaluators:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/select/Evaluator;

    .line 122
    .local v2, "innerEval":Lorg/jsoup/select/Evaluator;
    instance-of v3, v2, Lorg/jsoup/select/StructuralEvaluator$PreviousSibling;

    if-nez v3, :cond_1

    instance-of v3, v2, Lorg/jsoup/select/StructuralEvaluator$ImmediatePreviousSibling;

    if-eqz v3, :cond_0

    goto :goto_1

    .line 124
    .end local v2    # "innerEval":Lorg/jsoup/select/Evaluator;
    :cond_0
    goto :goto_0

    .line 123
    .restart local v2    # "innerEval":Lorg/jsoup/select/Evaluator;
    :cond_1
    :goto_1
    const/4 v1, 0x1

    return v1

    .line 126
    .end local v0    # "ce":Lorg/jsoup/select/CombiningEvaluator;
    .end local v2    # "innerEval":Lorg/jsoup/select/Evaluator;
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$static$0()Lorg/jsoup/nodes/NodeIterator;
    .locals 3

    .line 77
    new-instance v0, Lorg/jsoup/nodes/NodeIterator;

    new-instance v1, Lorg/jsoup/nodes/TextNode;

    const-string v2, ""

    invoke-direct {v1, v2}, Lorg/jsoup/nodes/TextNode;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/jsoup/nodes/Node;

    invoke-direct {v0, v1, v2}, Lorg/jsoup/nodes/NodeIterator;-><init>(Lorg/jsoup/nodes/Node;Ljava/lang/Class;)V

    return-object v0
.end method


# virtual methods
.method protected cost()I
    .locals 1

    .line 130
    iget-object v0, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->evaluator:Lorg/jsoup/select/Evaluator;

    invoke-virtual {v0}, Lorg/jsoup/select/Evaluator;->cost()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    return v0
.end method

.method evaluateMatch(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Node;)Z
    .locals 1
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "node"    # Lorg/jsoup/nodes/Node;

    .line 114
    const/4 v0, 0x0

    return v0
.end method

.method public matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Z
    .locals 4
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "element"    # Lorg/jsoup/nodes/Element;

    .line 88
    iget-boolean v0, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->checkSiblings:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 89
    invoke-virtual {p2}, Lorg/jsoup/nodes/Element;->firstElementSibling()Lorg/jsoup/nodes/Element;

    move-result-object v0

    .local v0, "sib":Lorg/jsoup/nodes/Element;
    :goto_0
    if-eqz v0, :cond_1

    .line 90
    if-eq v0, p2, :cond_0

    iget-object v2, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->evaluator:Lorg/jsoup/select/Evaluator;

    invoke-virtual {v2, p2, v0}, Lorg/jsoup/select/Evaluator;->matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 91
    return v1

    .line 89
    :cond_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->nextElementSibling()Lorg/jsoup/nodes/Element;

    move-result-object v0

    goto :goto_0

    .line 96
    .end local v0    # "sib":Lorg/jsoup/nodes/Element;
    :cond_1
    sget-object v0, Lorg/jsoup/select/StructuralEvaluator$Has;->NodeIterPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v0}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/NodeIterator;

    .line 97
    .local v0, "it":Lorg/jsoup/nodes/NodeIterator;, "Lorg/jsoup/nodes/NodeIterator<Lorg/jsoup/nodes/Node;>;"
    invoke-virtual {v0, p2}, Lorg/jsoup/nodes/NodeIterator;->restart(Lorg/jsoup/nodes/Node;)V

    .line 99
    :goto_1
    :try_start_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/NodeIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 100
    invoke-virtual {v0}, Lorg/jsoup/nodes/NodeIterator;->next()Lorg/jsoup/nodes/Node;

    move-result-object v2

    .line 101
    .local v2, "node":Lorg/jsoup/nodes/Node;
    if-ne v2, p2, :cond_2

    goto :goto_1

    .line 102
    :cond_2
    iget-object v3, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->evaluator:Lorg/jsoup/select/Evaluator;

    invoke-virtual {v3, p2, v2}, Lorg/jsoup/select/Evaluator;->matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Node;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_3

    .line 103
    nop

    .line 107
    sget-object v3, Lorg/jsoup/select/StructuralEvaluator$Has;->NodeIterPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v3, v0}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 103
    return v1

    .line 105
    .end local v2    # "node":Lorg/jsoup/nodes/Node;
    :cond_3
    goto :goto_1

    .line 107
    :cond_4
    sget-object v1, Lorg/jsoup/select/StructuralEvaluator$Has;->NodeIterPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v1, v0}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 108
    nop

    .line 109
    const/4 v1, 0x0

    return v1

    .line 107
    :catchall_0
    move-exception v1

    sget-object v2, Lorg/jsoup/select/StructuralEvaluator$Has;->NodeIterPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v2, v0}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 108
    throw v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 135
    iget-object v0, p0, Lorg/jsoup/select/StructuralEvaluator$Has;->evaluator:Lorg/jsoup/select/Evaluator;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, ":has(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
