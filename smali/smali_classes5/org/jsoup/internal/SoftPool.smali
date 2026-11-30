.class public Lorg/jsoup/internal/SoftPool;
.super Ljava/lang/Object;
.source "SoftPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final MaxIdle:I = 0xc


# instance fields
.field private final initializer:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "TT;>;"
        }
    .end annotation
.end field

.field final threadLocalStack:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/ref/SoftReference<",
            "Ljava/util/ArrayDeque<",
            "TT;>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    .local p0, "this":Lorg/jsoup/internal/SoftPool;, "Lorg/jsoup/internal/SoftPool<TT;>;"
    .local p1, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lorg/jsoup/internal/SoftPool;->initializer:Ljava/util/function/Supplier;

    .line 30
    new-instance v0, Lorg/jsoup/internal/SoftPool$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/jsoup/internal/SoftPool$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/internal/SoftPool;->threadLocalStack:Ljava/lang/ThreadLocal;

    .line 31
    return-void
.end method

.method static synthetic lambda$new$0()Ljava/lang/ref/SoftReference;
    .locals 2

    .line 30
    new-instance v0, Ljava/lang/ref/SoftReference;

    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public borrow()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 39
    .local p0, "this":Lorg/jsoup/internal/SoftPool;, "Lorg/jsoup/internal/SoftPool<TT;>;"
    invoke-virtual {p0}, Lorg/jsoup/internal/SoftPool;->getStack()Ljava/util/ArrayDeque;

    move-result-object v0

    .line 40
    .local v0, "stack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<TT;>;"
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 41
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 43
    :cond_0
    iget-object v1, p0, Lorg/jsoup/internal/SoftPool;->initializer:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method getStack()Ljava/util/ArrayDeque;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayDeque<",
            "TT;>;"
        }
    .end annotation

    .line 59
    .local p0, "this":Lorg/jsoup/internal/SoftPool;, "Lorg/jsoup/internal/SoftPool<TT;>;"
    iget-object v0, p0, Lorg/jsoup/internal/SoftPool;->threadLocalStack:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayDeque;

    .line 60
    .local v0, "stack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<TT;>;"
    if-nez v0, :cond_0

    .line 61
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    move-object v0, v1

    .line 62
    iget-object v1, p0, Lorg/jsoup/internal/SoftPool;->threadLocalStack:Ljava/lang/ThreadLocal;

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 64
    :cond_0
    return-object v0
.end method

.method public release(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 52
    .local p0, "this":Lorg/jsoup/internal/SoftPool;, "Lorg/jsoup/internal/SoftPool<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0}, Lorg/jsoup/internal/SoftPool;->getStack()Ljava/util/ArrayDeque;

    move-result-object v0

    .line 53
    .local v0, "stack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<TT;>;"
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    .line 54
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 56
    :cond_0
    return-void
.end method
