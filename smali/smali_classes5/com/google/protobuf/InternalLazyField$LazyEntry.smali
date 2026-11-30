.class Lcom/google/protobuf/InternalLazyField$LazyEntry;
.super Ljava/lang/Object;
.source "InternalLazyField.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/protobuf/InternalLazyField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LazyEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "TK;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private final entry:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "TK;",
            "Lcom/google/protobuf/InternalLazyField;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/Map$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "entry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK;",
            "Lcom/google/protobuf/InternalLazyField;",
            ">;)V"
        }
    .end annotation

    .line 310
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    .local p1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;Lcom/google/protobuf/InternalLazyField;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 311
    iput-object p1, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    .line 312
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Map$Entry;Lcom/google/protobuf/InternalLazyField$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/util/Map$Entry;
    .param p2, "x1"    # Lcom/google/protobuf/InternalLazyField$1;

    .line 307
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    invoke-direct {p0, p1}, Lcom/google/protobuf/InternalLazyField$LazyEntry;-><init>(Ljava/util/Map$Entry;)V

    return-void
.end method


# virtual methods
.method public getField()Lcom/google/protobuf/InternalLazyField;
    .locals 1

    .line 329
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/InternalLazyField;

    return-object v0
.end method

.method public getKey()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 316
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 2

    .line 321
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/InternalLazyField;

    .line 322
    .local v0, "field":Lcom/google/protobuf/InternalLazyField;
    if-nez v0, :cond_0

    .line 323
    const/4 v1, 0x0

    return-object v1

    .line 325
    :cond_0
    invoke-virtual {v0}, Lcom/google/protobuf/InternalLazyField;->getValue()Lcom/google/protobuf/MessageLite;

    move-result-object v1

    return-object v1
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 335
    .local p0, "this":Lcom/google/protobuf/InternalLazyField$LazyEntry;, "Lcom/google/protobuf/InternalLazyField$LazyEntry<TK;>;"
    instance-of v0, p1, Lcom/google/protobuf/MessageLite;

    if-eqz v0, :cond_0

    .line 341
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/InternalLazyField;

    iget-object v0, v0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    .line 342
    .local v0, "oldValue":Ljava/lang/Object;
    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField$LazyEntry;->entry:Ljava/util/Map$Entry;

    new-instance v2, Lcom/google/protobuf/InternalLazyField;

    move-object v3, p1

    check-cast v3, Lcom/google/protobuf/MessageLite;

    invoke-direct {v2, v3}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;)V

    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    return-object v0

    .line 336
    .end local v0    # "oldValue":Ljava/lang/Object;
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Lazy field only supports MessageLite values."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
