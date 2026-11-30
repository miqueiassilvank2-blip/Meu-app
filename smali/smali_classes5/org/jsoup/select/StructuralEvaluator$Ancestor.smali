.class Lorg/jsoup/select/StructuralEvaluator$Ancestor;
.super Lorg/jsoup/select/StructuralEvaluator;
.source "StructuralEvaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/select/StructuralEvaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Ancestor"
.end annotation


# direct methods
.method public constructor <init>(Lorg/jsoup/select/Evaluator;)V
    .locals 0
    .param p1, "evaluator"    # Lorg/jsoup/select/Evaluator;

    .line 185
    invoke-direct {p0, p1}, Lorg/jsoup/select/StructuralEvaluator;-><init>(Lorg/jsoup/select/Evaluator;)V

    .line 186
    return-void
.end method


# virtual methods
.method protected cost()I
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/jsoup/select/StructuralEvaluator$Ancestor;->evaluator:Lorg/jsoup/select/Evaluator;

    invoke-virtual {v0}, Lorg/jsoup/select/Evaluator;->cost()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    return v0
.end method

.method evaluateMatch(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Node;)Z
    .locals 3
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "node"    # Lorg/jsoup/nodes/Node;

    .line 190
    const/4 v0, 0x0

    if-ne p1, p2, :cond_0

    .line 191
    return v0

    .line 193
    :cond_0
    invoke-virtual {p2}, Lorg/jsoup/nodes/Node;->parent()Lorg/jsoup/nodes/Node;

    move-result-object v1

    .local v1, "parent":Lorg/jsoup/nodes/Node;
    :goto_0
    if-eqz v1, :cond_3

    .line 194
    invoke-virtual {p0, p1, v1}, Lorg/jsoup/select/StructuralEvaluator$Ancestor;->memoMatches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Node;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 195
    const/4 v0, 0x1

    return v0

    .line 196
    :cond_1
    if-ne v1, p1, :cond_2

    .line 197
    goto :goto_1

    .line 193
    :cond_2
    invoke-virtual {v1}, Lorg/jsoup/nodes/Node;->parent()Lorg/jsoup/nodes/Node;

    move-result-object v1

    goto :goto_0

    .line 199
    .end local v1    # "parent":Lorg/jsoup/nodes/Node;
    :cond_3
    :goto_1
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 209
    iget-object v0, p0, Lorg/jsoup/select/StructuralEvaluator$Ancestor;->evaluator:Lorg/jsoup/select/Evaluator;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s "

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
