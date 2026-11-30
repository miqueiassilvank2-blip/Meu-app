.class public Lorg/mozilla/javascript/HashSlotMap;
.super Ljava/lang/Object;
.source "HashSlotMap.java"

# interfaces
.implements Lorg/mozilla/javascript/SlotMap;


# instance fields
.field private final map:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Object;",
            "Lorg/mozilla/javascript/Slot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    .line 24
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/SlotMap;)V
    .locals 3
    .param p1, "oldMap"    # Lorg/mozilla/javascript/SlotMap;

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lorg/mozilla/javascript/SlotMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    .line 28
    invoke-interface {p1}, Lorg/mozilla/javascript/SlotMap;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Slot;

    .line 29
    .local v1, "n":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Slot;->copySlot()Lorg/mozilla/javascript/Slot;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/HashSlotMap;->add(Lorg/mozilla/javascript/Slot;)V

    .line 30
    .end local v1    # "n":Lorg/mozilla/javascript/Slot;
    goto :goto_0

    .line 31
    :cond_0
    return-void
.end method

.method static synthetic lambda$compute$1(Lorg/mozilla/javascript/SlotMap$SlotComputer;Ljava/lang/Object;ILjava/lang/Object;Lorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;
    .locals 1
    .param p0, "c"    # Lorg/mozilla/javascript/SlotMap$SlotComputer;
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "n"    # Ljava/lang/Object;
    .param p4, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 59
    invoke-interface {p0, p1, p2, p4}, Lorg/mozilla/javascript/SlotMap$SlotComputer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$modify$0(Ljava/lang/Object;IILjava/lang/Object;)Lorg/mozilla/javascript/Slot;
    .locals 1
    .param p0, "key"    # Ljava/lang/Object;
    .param p1, "index"    # I
    .param p2, "attributes"    # I
    .param p3, "n"    # Ljava/lang/Object;

    .line 52
    new-instance v0, Lorg/mozilla/javascript/Slot;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    return-object v0
.end method

.method private makeKey(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 1
    .param p1, "name"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 75
    if-nez p1, :cond_0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method private makeKey(Lorg/mozilla/javascript/Slot;)Ljava/lang/Object;
    .locals 1
    .param p1, "slot"    # Lorg/mozilla/javascript/Slot;

    .line 79
    iget-object v0, p1, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget v0, p1, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    :goto_0
    return-object v0
.end method


# virtual methods
.method public add(Lorg/mozilla/javascript/Slot;)V
    .locals 2
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 65
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/HashSlotMap;->makeKey(Lorg/mozilla/javascript/Slot;)Ljava/lang/Object;

    move-result-object v0

    .line 66
    .local v0, "name":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    return-void
.end method

.method public compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;
    .locals 3
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/mozilla/javascript/Slot;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Lorg/mozilla/javascript/SlotMap$SlotComputer<",
            "TS;>;)TS;"
        }
    .end annotation

    .line 58
    .local p3, "c":Lorg/mozilla/javascript/SlotMap$SlotComputer;, "Lorg/mozilla/javascript/SlotMap$SlotComputer<TS;>;"
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/HashSlotMap;->makeKey(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    .line 59
    .local v0, "name":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    new-instance v2, Lorg/mozilla/javascript/HashSlotMap$$ExternalSyntheticLambda0;

    invoke-direct {v2, p3, p1, p2}, Lorg/mozilla/javascript/HashSlotMap$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/SlotMap$SlotComputer;Ljava/lang/Object;I)V

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Slot;

    .line 60
    .local v1, "ret":Lorg/mozilla/javascript/Slot;
    return-object v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 40
    iget-object v0, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/javascript/Slot;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;
    .locals 3
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "attributes"    # I

    .line 51
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/HashSlotMap;->makeKey(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    .line 52
    .local v0, "name":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    new-instance v2, Lorg/mozilla/javascript/HashSlotMap$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p2, p3}, Lorg/mozilla/javascript/HashSlotMap$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Object;II)V

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Slot;

    return-object v1
.end method

.method public query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 45
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/HashSlotMap;->makeKey(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    .line 46
    .local v0, "name":Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Slot;

    return-object v1
.end method

.method public size()I
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/mozilla/javascript/HashSlotMap;->map:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    return v0
.end method
