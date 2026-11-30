.class public Lorg/jsoup/select/Nodes;
.super Ljava/util/ArrayList;
.source "Nodes.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/jsoup/nodes/Node;",
        ">",
        "Ljava/util/ArrayList<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .param p1, "initialCapacity"    # I

    .line 34
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    .line 35
    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TT;>;)V"
        }
    .end annotation

    .line 38
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "nodes":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 39
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 42
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "nodes":Ljava/util/List;, "Ljava/util/List<TT;>;"
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 43
    return-void
.end method

.method public varargs constructor <init>([Lorg/jsoup/nodes/Node;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 47
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "nodes":[Lorg/jsoup/nodes/Node;, "[TT;"
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 48
    return-void
.end method


# virtual methods
.method public after(Ljava/lang/String;)Lorg/jsoup/select/Nodes;
    .locals 2
    .param p1, "html"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/jsoup/select/Nodes<",
            "TT;>;"
        }
    .end annotation

    .line 145
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    .line 146
    .local v1, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v1, p1}, Lorg/jsoup/nodes/Node;->after(Ljava/lang/String;)Lorg/jsoup/nodes/Node;

    .line 147
    .end local v1    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    goto :goto_0

    .line 148
    :cond_0
    return-object p0
.end method

.method public asList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation

    .line 72
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public before(Ljava/lang/String;)Lorg/jsoup/select/Nodes;
    .locals 2
    .param p1, "html"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/jsoup/select/Nodes<",
            "TT;>;"
        }
    .end annotation

    .line 131
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    .line 132
    .local v1, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v1, p1}, Lorg/jsoup/nodes/Node;->before(Ljava/lang/String;)Lorg/jsoup/nodes/Node;

    .line 133
    .end local v1    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    goto :goto_0

    .line 134
    :cond_0
    return-object p0
.end method

.method public clear()V
    .locals 0

    .line 263
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->remove()Lorg/jsoup/select/Nodes;

    .line 264
    invoke-super {p0}, Ljava/util/ArrayList;->clear()V

    .line 265
    return-void
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1

    .line 29
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->clone()Lorg/jsoup/select/Nodes;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/jsoup/select/Nodes;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jsoup/select/Nodes<",
            "TT;>;"
        }
    .end annotation

    .line 56
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    new-instance v0, Lorg/jsoup/select/Nodes;

    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/jsoup/select/Nodes;-><init>(I)V

    .line 57
    .local v0, "clone":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Node;

    .line 58
    .local v2, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v2}, Lorg/jsoup/nodes/Node;->clone()Lorg/jsoup/nodes/Node;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/jsoup/select/Nodes;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 59
    .end local v2    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    :cond_0
    return-object v0
.end method

.method public deselect(I)Lorg/jsoup/nodes/Node;
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 242
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-super {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Node;

    return-object v0
.end method

.method public deselect(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 253
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-super {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public deselectAll()V
    .locals 0

    .line 273
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-super {p0}, Ljava/util/ArrayList;->clear()V

    .line 274
    return-void
.end method

.method public first()Lorg/jsoup/nodes/Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 174
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jsoup/select/Nodes;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Node;

    :goto_0
    return-object v0
.end method

.method public last()Lorg/jsoup/nodes/Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 182
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/jsoup/select/Nodes;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Node;

    :goto_0
    return-object v0
.end method

.method public outerHtml()Ljava/lang/String;
    .locals 2

    .line 106
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/jsoup/select/Nodes$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jsoup/select/Nodes$$ExternalSyntheticLambda0;-><init>()V

    .line 107
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 108
    const-string v1, "\n"

    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->joining(Ljava/lang/String;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 106
    return-object v0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 29
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0, p1}, Lorg/jsoup/select/Nodes;->remove(I)Lorg/jsoup/nodes/Node;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)Lorg/jsoup/nodes/Node;
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 211
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-super {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Node;

    .line 212
    .local v0, "old":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v0}, Lorg/jsoup/nodes/Node;->remove()V

    .line 213
    return-object v0
.end method

.method public remove()Lorg/jsoup/select/Nodes;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jsoup/select/Nodes<",
            "TT;>;"
        }
    .end annotation

    .line 92
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    .line 93
    .local v1, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v1}, Lorg/jsoup/nodes/Node;->remove()V

    .line 94
    .end local v1    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    goto :goto_0

    .line 95
    :cond_0
    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 225
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-super {p0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 226
    .local v0, "index":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 227
    const/4 v1, 0x0

    return v1

    .line 229
    :cond_0
    invoke-virtual {p0, v0}, Lorg/jsoup/select/Nodes;->remove(I)Lorg/jsoup/nodes/Node;

    .line 230
    const/4 v1, 0x1

    return v1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 285
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    const/4 v0, 0x0

    .line 286
    .local v0, "anyRemoved":Z
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 287
    .local v2, "o":Ljava/lang/Object;
    invoke-virtual {p0, v2}, Lorg/jsoup/select/Nodes;->remove(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    .line 288
    .end local v2    # "o":Ljava/lang/Object;
    goto :goto_0

    .line 289
    :cond_0
    return v0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 322
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "filter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<-TT;>;"
    const/4 v0, 0x0

    .line 323
    .local v0, "anyRemoved":Z
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 324
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Node;

    .line 325
    .local v2, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-interface {p1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 326
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 327
    const/4 v0, 0x1

    .line 329
    .end local v2    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    :cond_0
    goto :goto_0

    .line 330
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    :cond_1
    return v0
.end method

.method public replaceAll(Ljava/util/function/UnaryOperator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/UnaryOperator<",
            "TT;>;)V"
        }
    .end annotation

    .line 340
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "operator":Ljava/util/function/UnaryOperator;, "Ljava/util/function/UnaryOperator<TT;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 341
    invoke-virtual {p0, v0}, Lorg/jsoup/select/Nodes;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    invoke-interface {p1, v1}, Ljava/util/function/UnaryOperator;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    invoke-virtual {p0, v0, v1}, Lorg/jsoup/select/Nodes;->set(ILorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;

    .line 340
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 343
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 303
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p1, "toRemove":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    const/4 v0, 0x0

    .line 304
    .local v0, "anyRemoved":Z
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 305
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Node;

    .line 306
    .local v2, "el":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 307
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 308
    const/4 v0, 0x1

    .line 310
    .end local v2    # "el":Lorg/jsoup/nodes/Node;, "TT;"
    :cond_0
    goto :goto_0

    .line 311
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    :cond_1
    return v0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 29
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    check-cast p2, Lorg/jsoup/nodes/Node;

    invoke-virtual {p0, p1, p2}, Lorg/jsoup/select/Nodes;->set(ILorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;

    move-result-object p1

    return-object p1
.end method

.method public set(ILorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Node;
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)TT;"
        }
    .end annotation

    .line 196
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    .local p2, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-static {p2}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 197
    invoke-super {p0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Node;

    .line 198
    .local v0, "old":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v0, p2}, Lorg/jsoup/nodes/Node;->replaceWith(Lorg/jsoup/nodes/Node;)V

    .line 199
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 120
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->outerHtml()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public wrap(Ljava/lang/String;)Lorg/jsoup/select/Nodes;
    .locals 2
    .param p1, "html"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/jsoup/select/Nodes<",
            "TT;>;"
        }
    .end annotation

    .line 161
    .local p0, "this":Lorg/jsoup/select/Nodes;, "Lorg/jsoup/select/Nodes<TT;>;"
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notEmpty(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Lorg/jsoup/select/Nodes;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Node;

    .line 163
    .local v1, "node":Lorg/jsoup/nodes/Node;, "TT;"
    invoke-virtual {v1, p1}, Lorg/jsoup/nodes/Node;->wrap(Ljava/lang/String;)Lorg/jsoup/nodes/Node;

    .line 164
    .end local v1    # "node":Lorg/jsoup/nodes/Node;, "TT;"
    goto :goto_0

    .line 165
    :cond_0
    return-object p0
.end method
