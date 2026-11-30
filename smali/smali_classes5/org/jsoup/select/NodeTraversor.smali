.class public Lorg/jsoup/select/NodeTraversor;
.super Ljava/lang/Object;
.source "NodeTraversor.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final AfterHead:B = 0x1t

.field private static final VisitHead:B = 0x0t

.field private static final VisitTail:B = 0x2t


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 18
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static filter(Lorg/jsoup/select/NodeFilter;Lorg/jsoup/nodes/Node;)Lorg/jsoup/select/NodeFilter$FilterResult;
    .locals 5
    .param p0, "filter"    # Lorg/jsoup/select/NodeFilter;
    .param p1, "root"    # Lorg/jsoup/nodes/Node;

    .line 116
    move-object v0, p1

    .line 117
    .local v0, "node":Lorg/jsoup/nodes/Node;
    const/4 v1, 0x0

    .line 119
    .local v1, "depth":I
    :goto_0
    if-eqz v0, :cond_c

    .line 120
    invoke-interface {p0, v0, v1}, Lorg/jsoup/select/NodeFilter;->head(Lorg/jsoup/nodes/Node;I)Lorg/jsoup/select/NodeFilter$FilterResult;

    move-result-object v2

    .line 121
    .local v2, "result":Lorg/jsoup/select/NodeFilter$FilterResult;
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->STOP:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_0

    .line 122
    return-object v2

    .line 124
    :cond_0
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->CONTINUE:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_1

    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->childNodeSize()I

    move-result v3

    if-lez v3, :cond_1

    .line 125
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lorg/jsoup/nodes/Node;->childNode(I)Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 126
    add-int/lit8 v1, v1, 0x1

    .line 127
    goto :goto_0

    .line 131
    :cond_1
    :goto_1
    if-eqz v0, :cond_b

    .line 132
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v3

    if-nez v3, :cond_6

    if-gtz v1, :cond_2

    goto :goto_2

    .line 134
    :cond_2
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->CONTINUE:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-eq v2, v3, :cond_3

    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->SKIP_CHILDREN:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_4

    .line 135
    :cond_3
    invoke-interface {p0, v0, v1}, Lorg/jsoup/select/NodeFilter;->tail(Lorg/jsoup/nodes/Node;I)Lorg/jsoup/select/NodeFilter$FilterResult;

    move-result-object v2

    .line 136
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->STOP:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_4

    .line 137
    return-object v2

    .line 139
    :cond_4
    move-object v3, v0

    .line 140
    .local v3, "prev":Lorg/jsoup/nodes/Node;
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 141
    add-int/lit8 v1, v1, -0x1

    .line 142
    sget-object v4, Lorg/jsoup/select/NodeFilter$FilterResult;->REMOVE:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v4, :cond_5

    .line 143
    invoke-virtual {v3}, Lorg/jsoup/nodes/Node;->remove()V

    .line 144
    :cond_5
    sget-object v2, Lorg/jsoup/select/NodeFilter$FilterResult;->CONTINUE:Lorg/jsoup/select/NodeFilter$FilterResult;

    .line 145
    .end local v3    # "prev":Lorg/jsoup/nodes/Node;
    goto :goto_1

    .line 147
    :cond_6
    :goto_2
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->CONTINUE:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-eq v2, v3, :cond_7

    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->SKIP_CHILDREN:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_8

    .line 148
    :cond_7
    invoke-interface {p0, v0, v1}, Lorg/jsoup/select/NodeFilter;->tail(Lorg/jsoup/nodes/Node;I)Lorg/jsoup/select/NodeFilter$FilterResult;

    move-result-object v2

    .line 149
    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->STOP:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_8

    .line 150
    return-object v2

    .line 152
    :cond_8
    if-ne v0, p1, :cond_9

    .line 153
    return-object v2

    .line 154
    :cond_9
    move-object v3, v0

    .line 155
    .restart local v3    # "prev":Lorg/jsoup/nodes/Node;
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 156
    sget-object v4, Lorg/jsoup/select/NodeFilter$FilterResult;->REMOVE:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v4, :cond_a

    .line 157
    invoke-virtual {v3}, Lorg/jsoup/nodes/Node;->remove()V

    .line 158
    .end local v2    # "result":Lorg/jsoup/select/NodeFilter$FilterResult;
    .end local v3    # "prev":Lorg/jsoup/nodes/Node;
    :cond_a
    goto :goto_0

    .line 131
    .restart local v2    # "result":Lorg/jsoup/select/NodeFilter$FilterResult;
    :cond_b
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 160
    .end local v2    # "result":Lorg/jsoup/select/NodeFilter$FilterResult;
    :cond_c
    sget-object v2, Lorg/jsoup/select/NodeFilter$FilterResult;->CONTINUE:Lorg/jsoup/select/NodeFilter$FilterResult;

    return-object v2
.end method

.method public static filter(Lorg/jsoup/select/NodeFilter;Lorg/jsoup/select/Elements;)V
    .locals 4
    .param p0, "filter"    # Lorg/jsoup/select/NodeFilter;
    .param p1, "elements"    # Lorg/jsoup/select/Elements;

    .line 169
    invoke-static {p0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 170
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 171
    invoke-virtual {p1}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 172
    .local v1, "el":Lorg/jsoup/nodes/Element;
    invoke-static {p0, v1}, Lorg/jsoup/select/NodeTraversor;->filter(Lorg/jsoup/select/NodeFilter;Lorg/jsoup/nodes/Node;)Lorg/jsoup/select/NodeFilter$FilterResult;

    move-result-object v2

    sget-object v3, Lorg/jsoup/select/NodeFilter$FilterResult;->STOP:Lorg/jsoup/select/NodeFilter$FilterResult;

    if-ne v2, v3, :cond_0

    .line 173
    goto :goto_1

    .line 172
    .end local v1    # "el":Lorg/jsoup/nodes/Element;
    :cond_0
    goto :goto_0

    .line 174
    :cond_1
    :goto_1
    return-void
.end method

.method public static traverse(Lorg/jsoup/select/NodeVisitor;Lorg/jsoup/nodes/Node;)V
    .locals 10
    .param p0, "visitor"    # Lorg/jsoup/select/NodeVisitor;
    .param p1, "root"    # Lorg/jsoup/nodes/Node;

    .line 31
    invoke-static {p0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 32
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 33
    move-object v0, p1

    .line 34
    .local v0, "node":Lorg/jsoup/nodes/Node;
    invoke-virtual {p1}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v1

    .line 35
    .local v1, "rootNext":Lorg/jsoup/nodes/Node;
    const/4 v2, 0x0

    .line 36
    .local v2, "depth":I
    const/4 v3, 0x0

    .line 39
    .local v3, "state":B
    :goto_0
    const/4 v4, 0x0

    if-nez v3, :cond_7

    .line 41
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v5

    .line 42
    .local v5, "parent":Lorg/jsoup/nodes/Node;
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v6

    .line 43
    .local v6, "next":Lorg/jsoup/nodes/Node;
    if-eqz v5, :cond_0

    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->siblingIndex()I

    move-result v4

    .line 45
    .local v4, "sibIndex":I
    :cond_0
    invoke-interface {p0, v0, v2}, Lorg/jsoup/select/NodeVisitor;->head(Lorg/jsoup/nodes/Node;I)V

    .line 48
    if-eqz v5, :cond_6

    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v7

    if-eq v7, v5, :cond_6

    .line 49
    invoke-virtual {v5}, Lorg/jsoup/nodes/Node;->childNodeSize()I

    move-result v7

    if-ge v4, v7, :cond_1

    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Node;->childNode(I)Lorg/jsoup/nodes/Node;

    move-result-object v7

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 51
    .local v7, "occupant":Lorg/jsoup/nodes/Node;
    :goto_1
    if-nez v2, :cond_2

    move-object v8, v1

    goto :goto_2

    :cond_2
    move-object v8, v6

    .line 52
    .local v8, "boundary":Lorg/jsoup/nodes/Node;
    :goto_2
    if-eqz v7, :cond_3

    if-eq v7, v8, :cond_3

    .line 53
    move-object v0, v7

    .line 54
    const/4 v3, 0x1

    goto :goto_3

    .line 55
    :cond_3
    if-nez v2, :cond_4

    .line 56
    goto :goto_4

    .line 57
    :cond_4
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v9

    if-ne v9, v5, :cond_5

    .line 58
    move-object v0, v6

    goto :goto_3

    .line 60
    :cond_5
    move-object v0, v5

    .line 61
    add-int/lit8 v2, v2, -0x1

    .line 62
    const/4 v3, 0x2

    .line 64
    .end local v7    # "occupant":Lorg/jsoup/nodes/Node;
    .end local v8    # "boundary":Lorg/jsoup/nodes/Node;
    :goto_3
    goto :goto_0

    .line 65
    :cond_6
    const/4 v3, 0x1

    .line 67
    goto :goto_0

    .line 70
    .end local v4    # "sibIndex":I
    .end local v5    # "parent":Lorg/jsoup/nodes/Node;
    .end local v6    # "next":Lorg/jsoup/nodes/Node;
    :cond_7
    const/4 v5, 0x1

    if-ne v3, v5, :cond_8

    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->childNodeSize()I

    move-result v5

    if-lez v5, :cond_8

    .line 71
    invoke-virtual {v0, v4}, Lorg/jsoup/nodes/Node;->childNode(I)Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 72
    add-int/lit8 v2, v2, 0x1

    .line 73
    const/4 v3, 0x0

    .line 74
    goto :goto_0

    .line 77
    :cond_8
    invoke-interface {p0, v0, v2}, Lorg/jsoup/select/NodeVisitor;->tail(Lorg/jsoup/nodes/Node;I)V

    .line 79
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v4

    .line 80
    .local v4, "next":Lorg/jsoup/nodes/Node;
    if-nez v2, :cond_b

    .line 81
    if-eqz v4, :cond_a

    if-ne v4, v1, :cond_9

    goto :goto_4

    .line 82
    :cond_9
    move-object v0, v4

    .line 83
    const/4 v3, 0x0

    goto :goto_5

    .line 93
    .end local v4    # "next":Lorg/jsoup/nodes/Node;
    :cond_a
    :goto_4
    return-void

    .line 84
    .restart local v4    # "next":Lorg/jsoup/nodes/Node;
    :cond_b
    if-eqz v4, :cond_c

    .line 85
    move-object v0, v4

    .line 86
    const/4 v3, 0x0

    goto :goto_5

    .line 88
    :cond_c
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->parentNode()Lorg/jsoup/nodes/Node;

    move-result-object v0

    .line 89
    add-int/lit8 v2, v2, -0x1

    .line 90
    const/4 v3, 0x2

    .line 92
    .end local v4    # "next":Lorg/jsoup/nodes/Node;
    :goto_5
    goto :goto_0
.end method

.method public static traverse(Lorg/jsoup/select/NodeVisitor;Lorg/jsoup/select/Elements;)V
    .locals 2
    .param p0, "visitor"    # Lorg/jsoup/select/NodeVisitor;
    .param p1, "elements"    # Lorg/jsoup/select/Elements;

    .line 101
    invoke-static {p0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 102
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 103
    invoke-virtual {p1}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 104
    .local v1, "el":Lorg/jsoup/nodes/Element;
    invoke-static {p0, v1}, Lorg/jsoup/select/NodeTraversor;->traverse(Lorg/jsoup/select/NodeVisitor;Lorg/jsoup/nodes/Node;)V

    .end local v1    # "el":Lorg/jsoup/nodes/Element;
    goto :goto_0

    .line 105
    :cond_0
    return-void
.end method
